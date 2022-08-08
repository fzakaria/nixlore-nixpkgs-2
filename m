From: "ikselven" <ikselven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Synpatics touchpad missing with kernel 5.19
Date: Mon, 08 Aug 2022 10:51:38 +0000
Message-ID: <185623.c1207967059@nixpkgs.nixlore.dev>
In-Reply-To: <185623@nixpkgs.nixlore.dev>
References: <185623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185623#issuecomment-1207967059
X-GitHub-Login: ikselven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This happended to me as well, on a Tuxedo Aura Gen 1 with an ElanTech clickpad and NixOS 22.05.

Comparing the output of `lsmod` between kernel 5.18 and 5.19 I found three modules, which haven't been loaded on 5.19: `hid_generic`, `hid_multitouch` and `pinctrl_amd`. ~I added them to `boot.kernelModules`, ran `nixos-rebuild switch` and after  rebooting the touchpad is working again.~ Adding them to `boot.kernelModules` in my NixOS configuration did not help.

Edit: Was on the wrong kernel version, when testing if manually adding the modules would help.
