From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mit-scheme: 10.1.10 -> 11.2
Date: Sat, 07 Aug 2021 17:32:52 +0000
Message-ID: <133017.rc684658456@nixpkgs.nixlore.dev>
In-Reply-To: <133017.patch.f047ae82cdac@nixpkgs.nixlore.dev>
References: <133017@nixpkgs.nixlore.dev> <133017.patch.f047ae82cdac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133017#discussion_r684658456
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mit-scheme/default.nix b/pkgs/development/compilers/mit-scheme/default.nix
> @@ -16,49 +17,55 @@ stdenv.mkDerivation {
> [...]
> -  fixupPhase =
> +  postFixup =
>      '' wrapProgram $out/bin/mit-scheme${arch} --set MITSCHEME_LIBRARY_PATH \
>           $out/lib/mit-scheme${arch}
>      '';
>  
> -  nativeBuildInputs = [ makeWrapper gnum4 texinfo texLive automake ];
> +  nativeBuildInputs = [ makeWrapper gnum4 texinfo texLive automake ghostscript autoconf libtool];

```suggestion
  nativeBuildInputs = [ makeWrapper gnum4 texinfo texLive automake ghostscript autoconf libtool ];
```
