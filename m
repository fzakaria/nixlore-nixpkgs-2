From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synergy: Add patch to fix CVE-2020-15117
Date: Tue, 28 Jul 2020 08:45:50 +0000
Message-ID: <94041.rc461419033@nixpkgs.nixlore.dev>
In-Reply-To: <94041.patch.9e476fe740f4@nixpkgs.nixlore.dev>
References: <94041@nixpkgs.nixlore.dev> <94041.patch.9e476fe740f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94041#discussion_r461419033
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/synergy/default.nix b/pkgs/applications/misc/synergy/default.nix
> @@ -14,7 +14,14 @@ stdenv.mkDerivation rec {
>      sha256 = "1jk60xw4h6s5crha89wk4y8rrf1f3bixgh5mzh3cq3xyrkba41gh";
>    };
>  
> -  patches = [ ./build-tests.patch
> +  patches = [
> +    ./build-tests.patch
> +    # CVE-2020-15117
> +    (fetchpatch {

```suggestion
    (fetchpatch {
      name = "CVE-2020-15117.patch";
```
