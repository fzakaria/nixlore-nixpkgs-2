From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: use cfg.host.pkgs
Date: Fri, 23 Jun 2023 19:25:14 +0000
Message-ID: <238596.c1604769072@nixpkgs.nixlore.dev>
In-Reply-To: <238596@nixpkgs.nixlore.dev>
References: <238596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238596#issuecomment-1604769072
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We need a Darwin person to confirm this is fixing darwin.builder.

It's still broken on x86_64 because of CoreFoundation rpath hook problems breaking `e2fsprogs`. I have a workaround for that but I'm waiting for the Darwin stdenv rework to see if it's necessary to PR it.

In other words, LGTM; this is more correct even if it doesn't fix the package on all platforms immediately.
