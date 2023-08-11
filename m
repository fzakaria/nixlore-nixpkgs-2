From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: substitute* should fail when `--replace` fails
Date: Fri, 11 Aug 2023 17:40:55 +0000
Message-ID: <248565.c1675152578@nixpkgs.nixlore.dev>
In-Reply-To: <248565@nixpkgs.nixlore.dev>
References: <248565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248565#issuecomment-1675152578
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's a reasonable change, but there are a few cases where globs are used to do blanket changes, like:

    pkgs/development/python-modules/remi/default.nix:    substituteInPlace test/test_*.py

I suspect those have quite a few cases when no replacement happens and might need some form of opt-in to restore permissive behaviour.
