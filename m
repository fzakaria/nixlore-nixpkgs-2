From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.backports-zoneinfo: patch in zoneinfo and enable tests
Date: Fri, 04 Jun 2021 11:52:40 +0000
Message-ID: <125599.rc645510918@nixpkgs.nixlore.dev>
In-Reply-To: <125599.rc645405668@nixpkgs.nixlore.dev>
References: <125599@nixpkgs.nixlore.dev> <125599.rc645405668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125599#discussion_r645510918
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/backports-zoneinfo/default.nix b/pkgs/development/python-modules/backports-zoneinfo/default.nix
> @@ -16,7 +19,17 @@ buildPythonPackage rec {
> [...]
>    };
>  
> -  propagatedBuildInputs = lib.optionals (pythonOlder "3.7") [
> +  patches = [
> +    (substituteAll {
> +      name = "zoneinfo-path";
> +      src = ./zoneinfo.patch;
> +      zoneinfo = "${pkgs.tzdata}/share/zoneinfo";

Ah, good call. Updated!
