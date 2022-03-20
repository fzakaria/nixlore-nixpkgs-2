From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] initrd: Opt-in bare bones systemd-based initrd
Date: Sun, 20 Mar 2022 11:16:51 +0000
Message-ID: <164943.rc830600088@nixpkgs.nixlore.dev>
In-Reply-To: <164943.patch.d193ef8a5726@nixpkgs.nixlore.dev>
References: <164943@nixpkgs.nixlore.dev> <164943.patch.d193ef8a5726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164943#discussion_r830600088
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kernel/make-initrd-ng/src/main.rs b/pkgs/build-support/kernel/make-initrd-ng/src/main.rs
> @@ -0,0 +1,208 @@
> [...]
> +    queue: &mut NonRepeatingQueue<Box<Path>>,
> +) -> Result<(), Error> {
> +    let mut source = PathBuf::new();
> +    let mut target = Path::new(root).to_path_buf();
> +    let mut iter = p.components().peekable();
> +    while let Some(comp) = iter.next() {
> +        match comp {
> +            Component::Prefix(_) => panic!("This tool is not meant for Windows"),

Maybe you can add a `#[cfg(not(windows))]` or something to `main` to make this case unreachable? Then you can replace it with `unimplemented!()`.
