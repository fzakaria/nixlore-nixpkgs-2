From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gns3-server,gns3-gui: 2.2.35.1 -> 2.2.42
Date: Wed, 16 Aug 2023 11:40:17 +0000
Message-ID: <220547.rc1295767106@nixpkgs.nixlore.dev>
In-Reply-To: <220547.patch.67a16a0e60e7@nixpkgs.nixlore.dev>
References: <220547@nixpkgs.nixlore.dev> <220547.patch.67a16a0e60e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220547#discussion_r1295767106
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/truststore/default.nix b/pkgs/development/python-modules/truststore/default.nix
> @@ -0,0 +1,41 @@
> +{ lib
> +, python3

For pythonPackages `python3.pkgs` contents should be taken directly as input to the package function, instead of having `python3` as an input and accessing from there.

So: `buildPythonPackage, flit-core, aiohttp, httpx, pyopenssl, requests, trustme` should be directly listed here, `python3` removed, and the `python3.pkgs` references removed as well. See other examples in `development/python-modules/*`.
