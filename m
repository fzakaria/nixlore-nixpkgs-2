From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcfgthreads: enable cross-compiling on Darwin
Date: Tue, 09 Mar 2021 20:02:59 +0000
Message-ID: <115603.rc590679866@nixpkgs.nixlore.dev>
In-Reply-To: <115603.patch.8ad96b778613@nixpkgs.nixlore.dev>
References: <115603@nixpkgs.nixlore.dev> <115603.patch.8ad96b778613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115603#discussion_r590679866
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/windows/mcfgthreads/default.nix b/pkgs/os-specific/windows/mcfgthreads/default.nix
> @@ -18,6 +18,8 @@ stdenv.mkDerivation {
>      rm -r "$sourceRoot/debug" "$sourceRoot/release"
>    '';
>  
> +  patchPhase = "substituteInPlace Makefile.am --replace '-Werror' ''";

```suggestion
  postPatch = ''
    substituteInPlace Makefile.am --replace '-Werror' ''
  '';
```
