From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-repart: init
Date: Fri, 03 Feb 2023 17:37:37 +0000
Message-ID: <214396.c1416190286@nixpkgs.nixlore.dev>
In-Reply-To: <214396@nixpkgs.nixlore.dev>
References: <214396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214396#issuecomment-1416190286
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This module feels a bit like doing too much.

IMHO, we should simply be plumbing `repart.d` into the initrd, so it looks into `/etc/repart.d` of the root fs do do necessary (re)partitioning.

If we want to write these files declaratively, we already can (via `environment.etc`) - and we probably shouldn't add more than a simple thing converting from an attrset to the config file, if at all. I personally like how `nixos/modules/system/boot/systemd/oomd.nix` does this.
