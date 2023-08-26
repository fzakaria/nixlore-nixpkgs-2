From: "zmitchell" <zmitchell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RFC 140] Simple package paths, part 1a: Checking tool
Date: Sat, 26 Aug 2023 00:37:21 +0000
Message-ID: <250885.rc1306244129@nixpkgs.nixlore.dev>
In-Reply-To: <250885.patch.271eb0299503@nixpkgs.nixlore.dev>
References: <250885@nixpkgs.nixlore.dev> <250885.patch.271eb0299503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250885#discussion_r1306244129
X-GitHub-Login: zmitchell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/structure.rs b/pkgs/test/nixpkgs-check-by-name/src/structure.rs
> @@ -0,0 +1,149 @@
> [...]
> +    /// Read the structure of a Nixpkgs directory, displaying errors on the writer.
> +    /// May return early with I/O errors.
> +    pub fn new<W: io::Write>(path: &Path, writer: &mut ErrorWriter<W>) -> anyhow::Result<Nixpkgs> {
> +        let base_dir = path.join(BASE_SUBPATH);
> +
> +        let mut package_names = Vec::new();
> +
> +        for shard_entry in utils::read_dir_sorted(&base_dir)? {

I'm not sure what level of rigor you're looking for, but if you split this into a shard-handling layer and a package-handling layer you could property test this with `proptest`. The strategy (pun intended) would look something like this:
```rust
// inside test module

pub enum EntryType {
    File,
    Dir,
}

pub pkg_by_name_entry() -> impl Strategy<Value = (EntryType, String)> {
    (prop_oneof![
        EntryType::Dir,
        EntryType::File,
    ],
    <strategy generating strings>
    )
}

pub fn pkgs_by_name_entries(max_len: usize) -> impl Strategy<Value = Vec<(EntryType, String)>> {
    proptest::vec(pkgs_by_name_entry(), 0..max_len)
}

pub fn create_entries(base_dir: PathBuf, entries: Vec<(EntryType, String)>) {
    for (etype, name) in entries.iter() {
        let path = base_dir.join(name);
        use EntryType::*;
        match etype {
            Dir => <mkdir path>,
            File => <touch path>,
        }
    }
}

proptest!  {
    #[test]
    fn validates_shards(entries in pkgs_by_name_entries(100)) {
        let temp_dir = ...;
        create_entries(temp_dir, entries);
        # do some testing
        # delete temp_dir
    }
}
```
