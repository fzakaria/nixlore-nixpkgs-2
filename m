From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: add patches to fix CVE-2018-25032
Date: Sat, 26 Mar 2022 09:06:17 +0000
Message-ID: <165642.rc835741292@nixpkgs.nixlore.dev>
In-Reply-To: <165642.patch.a084137fac5a@nixpkgs.nixlore.dev>
References: <165642@nixpkgs.nixlore.dev> <165642.patch.a084137fac5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165642#discussion_r835741292
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
> @@ -33,7 +33,14 @@ stdenv.mkDerivation (rec {
>      sha256 = "c3e5e9fdd5004dcb542feda5ee4f0ff0744628baf8ed2dd5d66f8ca1197cb1a1";
>    };
>  
> -  patches = lib.optional stdenv.hostPlatform.isCygwin ./disable-cygwin-widechar.patch;
> +  patches = [
> +      # https://www.openwall.com/lists/oss-security/2022/03/24/1

```suggestion
      # https://nvd.nist.gov/vuln/detail/CVE-2018-25032
```
