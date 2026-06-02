From: "peigongdsd" <peigongdsd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME 42: On-screen keyboard broken
Date: Tue, 02 Jun 2026 22:25:20 +0000
Message-ID: <172629.c4607484519@nixpkgs.nixlore.dev>
In-Reply-To: <172629@nixpkgs.nixlore.dev>
References: <172629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172629#issuecomment-4607484519
X-GitHub-Login: peigongdsd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> king of making an issue about this. What do you think is the module/pkg at fault?

I did not take action because of my laziness, and I did not know if this works on others' side or not... if it works on your side, then,

Actually this requires patches on two sides. These variables are set on the modules of IMEs, e.g. https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/i18n/input-method/ibus.nix and this is the right behaviour if you're using some wm other than gnome. However, if one wants to use gnome with ibus, then they must have these settings disabled. So there should also be some setting in gnome, detecting if config has enabled ibus, and disable these variables respectively
