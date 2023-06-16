From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.genson: init at 1.2.2
Date: Fri, 16 Jun 2023 14:48:17 +0000
Message-ID: <237775.rc1232353533@nixpkgs.nixlore.dev>
In-Reply-To: <237775.rc1229916978@nixpkgs.nixlore.dev>
References: <237775@nixpkgs.nixlore.dev> <237775.rc1229916978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237775#discussion_r1232353533
X-GitHub-Login: erictapen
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

`getExe` sounds interesting, but think I can't get the built executable while building the package itself? Choos to just use `$out` as a shell variable.
