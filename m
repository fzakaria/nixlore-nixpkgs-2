From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot: installation hard-fails when no bootloader was previously installed
Date: Sat, 01 Jul 2023 08:28:19 +0000
Message-ID: <201677.c1615686893@nixpkgs.nixlore.dev>
In-Reply-To: <201677@nixpkgs.nixlore.dev>
References: <201677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201677#issuecomment-1615686893
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@waldheinz
> When I modified the code in question I focused on keeping the original functionality while fixing only the bug at hand. So I really can't tell what's the reason for doing the NIXOS_INSTALL_BOOTLOADER dance, maybe someone was surprised that his bootloader was replaced when he just wanted to change his NixOS installation? I think which is the outcome of "least surprise" is not entirely clear in this case.

In the context of Nix and NixOS it is quite surprising to me that `nixos-rebuild` _isn't_ effectively idempotent if using systemd-boot. This goes against the largely declarative nature of NixOS modules, and is particularly painful given it isn't documented in either the manual or the `boot.loader.systemd-boot` options.
