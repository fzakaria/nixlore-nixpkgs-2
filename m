From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark insecure
Date: Wed, 14 Dec 2022 21:11:06 +0000
Message-ID: <206130.rc1048974878@nixpkgs.nixlore.dev>
In-Reply-To: <206130.patch.8ec62e6387ee@nixpkgs.nixlore.dev>
References: <206130@nixpkgs.nixlore.dev> <206130.patch.8ec62e6387ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206130#discussion_r1048974878
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/2.7/default.nix b/pkgs/development/interpreters/python/cpython/2.7/default.nix
> @@ -356,5 +356,9 @@ in with passthru; stdenv.mkDerivation ({
>        # Higher priority than Python 3.x so that `/bin/python` points to `/bin/python2`
>        # in case both 2 and 3 are installed.
>        priority = -100;
> +      knownVulnerabilities = [
> +        "CVE-2022-37454"

See https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1352180307, CVE-2022-37454 doesn't apply to Python 2.7.
