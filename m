From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Mon, 28 Nov 2022 04:22:49 +0000
Message-ID: <201859.rc1033115273@nixpkgs.nixlore.dev>
In-Reply-To: <201859.rc1033045517@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev> <201859.rc1033045517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#discussion_r1033115273
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/2.7/default.nix b/pkgs/development/interpreters/python/cpython/2.7/default.nix
> @@ -335,8 +335,9 @@ in with passthru; stdenv.mkDerivation ({
> [...]
>        maintainers = with lib.maintainers; [ fridh ];
> -      # Higher priority than Python 3.x so that `/bin/python` points to `/bin/python2`
> -      # in case both 2 and 3 are installed.
> -      priority = -100;
> +      knownVulnerabilities = [
> +        "CVE-2020-26116" # CVSS 7.2
> +        "CVE-2020-27619" # CVSS 9.8
> +      ];

Changed the content as per comment on https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1328520336 and other opinions/suggestions that have come up in the thread.
