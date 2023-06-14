From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.genson: init at 1.2.2
Date: Wed, 14 Jun 2023 16:54:54 +0000
Message-ID: <237775.rc1229916978@nixpkgs.nixlore.dev>
In-Reply-To: <237775@nixpkgs.nixlore.dev>
References: <237775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237775#discussion_r1229916978
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/genson/fix-test-bin.patch b/pkgs/development/python-modules/genson/fix-test-bin.patch
> @@ -0,0 +1,19 @@
> [...]
> ++from os import path, environ
> + from subprocess import Popen, PIPE
> + from . import base
> + from genson import SchemaBuilder
> + 
> + BASE_SCHEMA = {"$schema": SchemaBuilder.DEFAULT_URI}
> +-BIN_PATH = path.abspath(path.join(__file__, '..', '..', 'bin', 'genson.py'))
> ++BIN_PATH = path.abspath(path.join(environ['out'], 'bin', 'genson'))

It seems simpler to use `substituteInPlace` and set `BINPATH = ${lib.getExe genson}`.
But I do not know which is better.
