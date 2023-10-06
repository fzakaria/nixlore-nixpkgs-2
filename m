From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTest: fix tests defined with pkgs.nixosTest
Date: Fri, 06 Oct 2023 19:01:25 +0000
Message-ID: <259318.c1751279422@nixpkgs.nixlore.dev>
In-Reply-To: <259318@nixpkgs.nixlore.dev>
References: <259318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259318#issuecomment-1751279422
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke evaluation on Hydra and thus blocks nixos-unstable channel.  https://hydra.nixos.org/jobset/nixos/trunk-combined#tabs-errors

Simple repro:
```
$ nix eval -f nixos/release-combined.nix nixos.tests.acme.x86_64-linux.outPath
error: The option `nodes.acme.nixpkgs.system' does not exist. Definition values:
       - In `/home/vcunat/nix/pkgs-1/nixos/lib/testing/nodes.nix':
           {
             _type = "if";
             condition = false;
             content = "x86_64-linux";
           }
```
(bisected here)
