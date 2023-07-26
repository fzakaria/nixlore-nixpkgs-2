From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6Packages.qt6gtk2: init at 0.2
Date: Wed, 26 Jul 2023 18:15:16 +0000
Message-ID: <245571.c1652282631@nixpkgs.nixlore.dev>
In-Reply-To: <245571@nixpkgs.nixlore.dev>
References: <245571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245571#issuecomment-1652282631
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While working on this, I noticed `/lib/qt-6/plugins` is only added to `environment.profileRelativeSessionVariables` when `qt.enable = true` (https://github.com/NixOS/nixpkgs/pull/211003).

I think this should always be the case; adding qt6 plugins to my environment (e.g. through home-manager) should make them work, similarly to [qt{4,5}](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/environment.nix#L41) and [GTK{2,3,4}](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/environment.nix#L43).
