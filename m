From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flann: refactor
Date: Fri, 09 Jul 2021 12:37:55 +0000
Message-ID: <129491.rc666917099@nixpkgs.nixlore.dev>
In-Reply-To: <129491.patch.44471cd70130@nixpkgs.nixlore.dev>
References: <129491@nixpkgs.nixlore.dev> <129491.patch.44471cd70130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129491#discussion_r666917099
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flann/default.nix b/pkgs/development/libraries/flann/default.nix
> @@ -1,24 +1,59 @@
> [...]
> +, enablePython ? false
> +}:
>  
> -stdenv.mkDerivation {
> -  name = "flann-1.9.1";
> +assert enablePython -> python != null;
> +
> +stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation rec {
```
not required.
