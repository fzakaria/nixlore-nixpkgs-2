From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lightdm-slick-greeter breaks my nixosConfiguration
Date: Sat, 20 Aug 2022 08:31:09 +0000
Message-ID: <187561.c1221258490@nixpkgs.nixlore.dev>
In-Reply-To: <187561@nixpkgs.nixlore.dev>
References: <187561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187561#issuecomment-1221258490
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes I updated the cinnamon module to use slick greeter as default (since it is the default in mint, previously the module does not specify one and you will be default to the gtk-greeter in most case). If you already manually specified a greeter, we won't do any choice for you, so:

- If you wish to use slick greeter, remove the enso-os line from you configuration.
- If you wish to use enso-os greeter, add `services.xserver.displayManager.lightdm.greeters.slick.enable = false;`

This is also the behavior if you use Pantheon that we will not silently disable any greeter for you if you explicitly specified one.

---

Edited: Sorry I relied too fast, but it is still worth to mention that for cinnamon users the default is changed and you can follow the above steps if you see a conflict (and to use gtk greeter again just disable the slick greeter). For other lightdm users if you see a greeter change (or a conflict) it is my fault and it is not expected, https://github.com/NixOS/nixpkgs/pull/187564 should be the fix.
