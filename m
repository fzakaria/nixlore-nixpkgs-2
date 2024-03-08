From: "aviallon" <aviallon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd 254: systemd-vconsole-setup fails in stage 1
Date: Fri, 08 Mar 2024 21:25:14 +0000
Message-ID: <257904.c1986440683@nixpkgs.nixlore.dev>
In-Reply-To: <257904@nixpkgs.nixlore.dev>
References: <257904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257904#issuecomment-1986440683
X-GitHub-Login: aviallon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issue looks to originate from here:
https://github.com/NixOS/nixpkgs/blob/22dfa9e8ca9772b3dbb0e19a1d283886bfbaa6e5/nixos/modules/config/console.nix#L167-L169

The problem being that, `systemd-vconsole-setup` uses `/etc/vconsole.conf` as its source of truth. Therefore, even if `console.earlySetup` is not set, we must ensure that `/etc/kbd/consolefonts` is properly copied.
