From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: use libgcc from pkgsHostHost
Date: Sun, 22 Oct 2023 10:08:29 +0000
Message-ID: <259964.rc1367875959@nixpkgs.nixlore.dev>
In-Reply-To: <259964.patch.be6561ee4b60@nixpkgs.nixlore.dev>
References: <259964@nixpkgs.nixlore.dev> <259964.patch.be6561ee4b60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259964#discussion_r1367875959
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/default.nix b/pkgs/development/libraries/glibc/default.nix
> @@ -17,7 +18,7 @@ in
>  
>  (callPackage ./common.nix { inherit stdenv; } {
>    inherit withLinuxHeaders withGd profilingLibraries withLibcrypt;
> -  pname = "glibc" + lib.optionalString withGd "-gd" + lib.optionalString (stdenv.cc.isGNU && libgcc==null) "-nolibgcc";
> +  pname = "glibc" + lib.optionalString withGd "-gd" + lib.optionalString (stdenv.cc.isGNU && libgccHostHost==null) "-nolibgcc";

```suggestion
  pname = "glibc" + lib.optionalString withGd "-gd" + lib.optionalString (stdenv.cc.isGNU && libgcc==null) "-nolibgcc";
```
