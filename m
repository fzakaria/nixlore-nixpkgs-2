From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.shapely: 1.8.2 -> 1.8.4
Date: Thu, 15 Sep 2022 17:46:59 +0000
Message-ID: <190157.rc972272671@nixpkgs.nixlore.dev>
In-Reply-To: <190157.patch.2b6c72e17306@nixpkgs.nixlore.dev>
References: <190157@nixpkgs.nixlore.dev> <190157.patch.2b6c72e17306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190157#discussion_r972272671
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shapely/default.nix b/pkgs/development/python-modules/shapely/default.nix
> @@ -58,6 +51,15 @@ buildPythonPackage rec {
>  
>    disabledTests = [
>      "test_collection"
> +  ] ++ lib.optionals stdenv.isDarwin [

```suggestion
  ] ++ lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [
```
These only fail on aarch64, on x86_64 they pass.
