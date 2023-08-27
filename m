From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RFC 140] Simple package paths, part 1a: Checking tool
Date: Sun, 27 Aug 2023 23:40:55 +0000
Message-ID: <250885.rc1306747867@nixpkgs.nixlore.dev>
In-Reply-To: <250885.rc1306244129@nixpkgs.nixlore.dev>
References: <250885@nixpkgs.nixlore.dev> <250885.rc1306244129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250885#discussion_r1306747867
X-GitHub-Login: infinisil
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

Thanks for the suggestion! I think this is a bit overboard, I'm fairly happy with the existing integration tests in `./tests`, which do at least cover all of the potential errors. And the checking isn't so complicated that I think we can benefit a lot from property tests. Especially since it seems pretty hard to come up with beneficial ones. So I'd like to leave it at that for now.
