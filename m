From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/croc: init
Date: Mon, 08 Mar 2021 00:48:11 +0000
Message-ID: <93629.c792391843@nixpkgs.nixlore.dev>
In-Reply-To: <93629@nixpkgs.nixlore.dev>
References: <93629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93629#issuecomment-792391843
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've successfully tested `croc` with `ProtectProc=noaccess` and `ProcSubset=pid` (more restrictive than `all`) on `linux` 5.10 and systemd `247`, both manually and by adding `boot.kernelPackages = pkgs.linuxPackages_latest_hardened` to `nixos/tests/croc.nix`'s `relay`.
I've also:
- disabled `@privileged` syscalls.
- disabled access to `/etc`.
 
@aanderse thanks, for me it's good for merging.
