From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: Add option to influence override strategies in systemd units
Date: Thu, 27 Oct 2022 10:25:01 +0000
Message-ID: <186314.c1293316134@nixpkgs.nixlore.dev>
In-Reply-To: <186314@nixpkgs.nixlore.dev>
References: <186314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186314#issuecomment-1293316134
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test now fails to build:

```
❯ nix-build nixos/tests/systemd-machinectl.nix
error: attribute 'overrideStrategy' missing

       at /home/flokli/dev/nixos/nixpkgs/nixos/lib/systemd-lib.nix:197:35:

          196|           (n: v: v.unit)
          197|           (lib.filterAttrs (n: v: v.overrideStrategy == "asDropinIfExists") units))}; do
             |                                   ^
          198|         fn=$(basename $i/*)
(use '--show-trace' to show detailed location information)

```
