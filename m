From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] pkgs/tools/compression: cleanup of various packages
Date: Mon, 18 Jan 2021 18:53:06 +0000
Message-ID: <104849.rc559749083@nixpkgs.nixlore.dev>
In-Reply-To: <104849.patch.763d3e827aea@nixpkgs.nixlore.dev>
References: <104849@nixpkgs.nixlore.dev> <104849.patch.763d3e827aea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104849#discussion_r559749083
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/bsdiff/default.nix b/pkgs/tools/compression/bsdiff/default.nix
> @@ -20,18 +19,15 @@ stdenv.mkDerivation rec {
> [...]
> -    cp bsdiff.1  $out/share/man/man1
> -    cp bspatch.1 $out/share/man/man1
> +    cp {bsdiff,bspatch} $out/bin
> +    cp {bsdiff.1,bspatch.1} $out/share/man/man1
>    '';
>  
> -  meta = {
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
