From: "Kha" <Kha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elan: set LEAN_CC to stdenv cc
Date: Sun, 19 Dec 2021 16:36:00 +0000
Message-ID: <151328.rc771973091@nixpkgs.nixlore.dev>
In-Reply-To: <151328.rc771967574@nixpkgs.nixlore.dev>
References: <151328@nixpkgs.nixlore.dev> <151328.rc771967574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151328#discussion_r771973091
X-GitHub-Login: Kha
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

Right, libc requires further cc-wrapper simulation... I *was* thinking about libraries in nix-shells, yes. I assume that is how one would build Lake packages dependent on external libraries on NixOS.
