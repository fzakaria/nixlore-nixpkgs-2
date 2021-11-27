From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd-boot fails to recognize keyboard input on some systems
Date: Sat, 27 Nov 2021 09:40:17 +0000
Message-ID: <143847.c980532038@nixpkgs.nixlore.dev>
In-Reply-To: <143847@nixpkgs.nixlore.dev>
References: <143847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143847#issuecomment-980532038
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try `nixos-rebuild --install-bootloader...` to overwrite the existing broken bootloader. Normal rebuilds use `bootctl update` which should noop if the version is the same. You need https://github.com/NixOS/nixpkgs/issues/144007 for the `--install-bootloader` to work.
