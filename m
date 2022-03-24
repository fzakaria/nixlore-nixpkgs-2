From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] initrd: Opt-in bare bones systemd-based initrd
Date: Thu, 24 Mar 2022 18:15:21 +0000
Message-ID: <164943.rc834597891@nixpkgs.nixlore.dev>
In-Reply-To: <164943.rc830600088@nixpkgs.nixlore.dev>
References: <164943@nixpkgs.nixlore.dev> <164943.rc830600088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164943#discussion_r834597891
X-GitHub-Login: flokli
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

I think having it panic if someone compiles this for windows is fine :-)
