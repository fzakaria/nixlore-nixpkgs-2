From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: enable davix and ssl support
Date: Tue, 08 Nov 2022 07:14:20 +0000
Message-ID: <200096.rc1016216817@nixpkgs.nixlore.dev>
In-Reply-To: <200096.patch.49200371a2a6@nixpkgs.nixlore.dev>
References: <200096@nixpkgs.nixlore.dev> <200096.patch.49200371a2a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200096#discussion_r1016216817
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/root/default.nix b/pkgs/applications/science/misc/root/default.nix
> @@ -66,6 +68,7 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ makeWrapper cmake pkg-config git ];
>    buildInputs = [
> +    davix

Not available on darwin right now
```suggestion
  buildInputs = lib.optionals (!davix.meta.broken) [
    davix
  ] ++ [
```
