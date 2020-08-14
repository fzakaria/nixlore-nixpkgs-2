From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chrootenv: ignore SIGINT while waiting for child
Date: Fri, 14 Aug 2020 12:38:35 +0000
Message-ID: <95360.c674054061@nixpkgs.nixlore.dev>
In-Reply-To: <95360@nixpkgs.nixlore.dev>
References: <95360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95360#issuecomment-674054061
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's how I tested it:

`$(nix-build -QE '(import <nixpkgs> {}).buildFHSUserEnv { name = "test"; targetPkgs = pkgs: [ pkgs.gdb ]; }')/bin/test -c gdb`

Without this change, ctrl-c terminates chrootenv, and leaves gdb running (at least briefly).

With this change, ctrl-c gets sent only to gdb, and works as expected.

For bubblewrap:

`$(nix-build -QE '(import <nixpkgs> {}).buildFHSUserEnvBubblewrap { name = "test"; targetPkgs = pkgs: [ pkgs.gdb ]; }')/bin/test -c gdb`

ctrl-c appears to terminate both gdb and bwrap instantly.  Looks like there's actually an issue about it:

https://github.com/containers/bubblewrap/issues/369
