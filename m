From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kernel: Fix overriding
Date: Fri, 10 Dec 2021 11:29:54 +0000
Message-ID: <149455.r828789750@nixpkgs.nixlore.dev>
In-Reply-To: <149455@nixpkgs.nixlore.dev>
References: <149455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149455#pullrequestreview-828789750
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`nix-build -A linux.passthru.tests`

```
error: attribute 'override' missing

       at /home/atemu/Projects/nixpkgs/nixos/modules/system/boot/kernel.nix:41:18:

           40|       apply = kernelPackages: kernelPackages.extend (self: super: {
           41|         kernel = super.kernel.override (originalArgs: {
             |                  ^
           42|           inherit randstructSeed;
(use '--show-trace' to show detailed location information)
```
