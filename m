From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Sat, 19 Nov 2022 06:26:05 +0000
Message-ID: <201859.rc1027043780@nixpkgs.nixlore.dev>
In-Reply-To: <201859.patch.d9fbb33f9296@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev> <201859.patch.d9fbb33f9296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#discussion_r1027043780
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/2.7/default.nix b/pkgs/development/interpreters/python/cpython/2.7/default.nix
> @@ -335,8 +335,10 @@ in with passthru; stdenv.mkDerivation ({
> [...]
>        maintainers = with lib.maintainers; [ fridh ];
> -      # Higher priority than Python 3.x so that `/bin/python` points to `/bin/python2`
> -      # in case both 2 and 3 are installed.
> -      priority = -100;
> +      knownVulnerabilites = [
> +        "CVE-2020-26116" # CVSS 7.2
> +        "CVE-2020-27619" # CVSS 9.8
> +        "CVE-2021-3177"  # CVSS 9.8

This (CVE-2021-3177) has a patch on the tree, might remove from this list.

The other two have been unpatched afaik.
