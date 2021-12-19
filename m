From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elan: set LEAN_CC to stdenv cc
Date: Sun, 19 Dec 2021 16:32:37 +0000
Message-ID: <151328.rc771972756@nixpkgs.nixlore.dev>
In-Reply-To: <151328.rc771967574@nixpkgs.nixlore.dev>
References: <151328@nixpkgs.nixlore.dev> <151328.rc771967574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151328#discussion_r771972756
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/elan/0001-dynamically-patchelf-binaries.patch b/pkgs/applications/science/logic/elan/0001-dynamically-patchelf-binaries.patch
> @@ -22,13 +22,13 @@ index c51e76d..ae8159e 100644
> [...]
> ++    if dest_path.file_name() == Some(::std::ffi::OsStr::new("leanc")) {
>  +        use std::os::unix::fs::PermissionsExt;
>  +        let new_path = dest_path.with_extension("orig");
>  +        ::std::fs::rename(dest_path, &new_path)?;
>  +        ::std::fs::write(dest_path, format!(r#"#! @shell@
> -+exec -a "$0" {} "$@" --dynamic-linker=@dynamicLinker@
> -+"#, new_path.to_str().unwrap()))?;
> ++LEAN_CC=@cc@ exec -a "$0" {} "$@" -L {}/lib  # use bundled libraries, but not bundled compiler that doesn't know about NIX_LDFLAGS

> So just to name the alternative solution, we could just stick NIX_CFLAGS_COMPILE and NIX_LDFLAGS in there and we would probably already be covering 99% of the libraries out there without fully emulating cc-wrapper.

I'm not sure what you mean, those two variables are not set on nixos:
```
$ echo $NIX_CFLAGS_COMPILE $NIX_LDFLAGS

```

And even if they're set, they don't include the include path to the libc headers:
```
$ nix-shell -p zlib --command 'echo $NIX_CFLAGS_COMPILE $NIX_LDFLAGS'
-frandom-seed=f1ilflm2wm -isystem /nix/store/kva76kxzfljikns3yxrxyn76m9gdmqc4-zlib-1.2.11-dev/include -isystem /nix/store/kva76kxzfljikns3yxrxyn76m9gdmqc4-zlib-1.2.11-dev/include -rpath /nix/store/f1ilflm2wmkcq90b0bljcfs9vz0h41bb-shell/lib64 -rpath /nix/store/f1ilflm2wmkcq90b0bljcfs9vz0h41bb-shell/lib -L/nix/store/0vx5lr4639brlghdwn8fzgzvn7ca0hwp-zlib-1.2.11/lib -L/nix/store/0vx5lr4639brlghdwn8fzgzvn7ca0hwp-zlib-1.2.11/lib
```
