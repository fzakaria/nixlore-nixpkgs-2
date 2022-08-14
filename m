From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-stage-1: unify initrd fstab generation logic with system fstab
Date: Sun, 14 Aug 2022 16:55:17 +0000
Message-ID: <186163.c1214414422@nixpkgs.nixlore.dev>
In-Reply-To: <186163@nixpkgs.nixlore.dev>
References: <186163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186163#issuecomment-1214414422
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it actually wouldn't be too invasive to have `nixos/modules/tasks/filesystems.nix` set the initrd fstab value in addition to the system fstab and have them share an implementation

I pushed the changes I did in a separate branch (as I haven't actually tested this yet), but do you think something like the following commit would be acceptable @NickCao?
https://github.com/lilyinstarlight/nixpkgs/commit/252b742114fee1e732143959ee3f79a32772bea7

Also do you think I should just set `boot.initrd.system.contents."/etc/fstab".source = initrdFstab;` from `nixos/modules/tasks/filesystems.nix` or do I need to create an internal read-only option to pass around the data like from recent commit https://github.com/NixOS/nixpkgs/commit/ec3e1c6a3a19e1eaf14d8697e99922c192129574?

Presumably there was a reason to do that there, but I'm not certain if it applies here. In case it should be done for this, I also drafted that sort of change at https://github.com/lilyinstarlight/nixpkgs/commit/8670a18ed6662b5e879b1878ef58672d1dc8cbf5
