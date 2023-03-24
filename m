From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg-user-dirs is currently broken (Freedesktop, NixOS desktop)
Date: Fri, 24 Mar 2023 10:31:17 +0000
Message-ID: <221604.c1482582271@nixpkgs.nixlore.dev>
In-Reply-To: <221604@nixpkgs.nixlore.dev>
References: <221604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221604#issuecomment-1482582271
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, that’s right. Your desktop environment is responsible for calling it. You should have `xdg-data-dirs` in `environment.systemPackages`:

https://github.com/NixOS/nixpkgs/blob/f3f4e74d694d928e27962312ade98b220d2af085/nixos/modules/services/x11/desktop-managers/gnome.nix#L463

Which should link autostart file to `/run/current-system/sw/etc/xdg/autostart/`.

Then your DE should run it on startup.
