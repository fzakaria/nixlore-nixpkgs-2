From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: escape mount options
Date: Sat, 22 Oct 2022 21:10:24 +0000
Message-ID: <197254.c1287920459@nixpkgs.nixlore.dev>
In-Reply-To: <197254@nixpkgs.nixlore.dev>
References: <197254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197254#issuecomment-1287920459
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Problem found: stage-1 builds up its own fstab from the declared fsinfo file as it goes through it and then relies on `mount`'s fstab parsing.

This is odd but I'm going to leave it as is and escape those strings in fsinfo. I don't want to touch stage-1. systemd in initrd shouldn't have any of these issues since it uses the fstab generated in filesystems and that's the future anyways.
