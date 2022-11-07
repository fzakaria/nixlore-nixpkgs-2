From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php-parallel-lint: fix build
Date: Mon, 07 Nov 2022 17:17:18 +0000
Message-ID: <200049.c1305936851@nixpkgs.nixlore.dev>
In-Reply-To: <200049@nixpkgs.nixlore.dev>
References: <200049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200049#issuecomment-1305936851
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running  `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` results in this error/log
~~~
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/zg4r41nmjznf5zv4ksz236av5ragavb0-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Generating autoload files
Generated autoload files

Box Requirements Checker
========================

> Using PHP 8.0.25
> PHP is using the following php.ini file:
  WARNING: No configuration file (php.ini) used by PHP!

> Checking Box requirements:
  E.....


 [ERROR] Your system is not ready to run the application.


Fix the following mandatory requirements:
=========================================

 * The application requires the version "^8.1" or greater.

~~~
which I do not understand because `nix shell .#php.packages.php-parallel-lint --command php-parallel-lint --help` works fine and `nix shell .#php --command php --version` reports 8.1.12.
