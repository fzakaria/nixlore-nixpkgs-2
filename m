From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adding a step in the installation documentation for Legacy Boot.
Date: Mon, 12 Apr 2021 21:56:25 +0000
Message-ID: <119234.c818268945@nixpkgs.nixlore.dev>
In-Reply-To: <119234@nixpkgs.nixlore.dev>
References: <119234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119234#issuecomment-818268945
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Which bootloader did you select to use?

Our tests [don't set the bootable flag on the partition](https://github.com/NixOS/nixpkgs/blob/f2e13fa173d91243c64dc5139baa483256fc5172/nixos/tests/installer.nix#L388-L390), and [still boot successfully](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.installer.simple.x86_64-linux).

It might be that some bootloaders (e.g. syslinux) want it to be set.

One hard thing to reconcile in these docs is that the instructions are not generic. They assume you are following those instructions, or know what the pitfalls are when you stray, as trying to cater to all different possible configurations in itself would become a full manual. We're using a minimum amount of commands, and strong opinions in those commands to reduce the section as much as possible.
