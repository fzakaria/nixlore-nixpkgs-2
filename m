From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnatpmp: fix install
Date: Mon, 26 Jun 2023 12:26:13 +0000
Message-ID: <239903.rc1242114400@nixpkgs.nixlore.dev>
In-Reply-To: <239903.patch.7d7d7c754d88@nixpkgs.nixlore.dev>
References: <239903@nixpkgs.nixlore.dev> <239903.patch.7d7d7c754d88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239903#discussion_r1242114400
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libnatpmp/default.nix b/pkgs/development/libraries/libnatpmp/default.nix
> @@ -9,6 +14,14 @@ stdenv.mkDerivation rec {
>      hash = "sha256-BoTtLIQGQ351GaG9IOqDeA24cbOjpddSMRuj6Inb/HA=";
>    };
>  
> +  patches = [
> +    # install natpmp_declspec.h too, else nothing that uses this library will build
> +    (fetchpatch {
> +      url = "https://github.com/miniupnp/libnatpmp/commit/5f4a7c65837a56e62c133db33c28cd1ea71db662.patch";
> +      sha256 = "sha256-tvoGFmo5AzUgb40bIs/EzikE0ex1SFzE5peLXhktnbc=";

```suggestion
      hash = "sha256-tvoGFmo5AzUgb40bIs/EzikE0ex1SFzE5peLXhktnbc=";
```
