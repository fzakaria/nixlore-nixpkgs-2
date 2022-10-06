From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: 28.0.3 (additional to 27.x)
Date: Thu, 06 Oct 2022 19:14:43 +0000
Message-ID: <194578.c1270566489@nixpkgs.nixlore.dev>
In-Reply-To: <194578@nixpkgs.nixlore.dev>
References: <194578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194578#issuecomment-1270566489
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we missing `qtx11extras` for Qt6

It's fine, doesn't exist/not needed in Qt6

For Qt6, in all-packages.nix you need to replace `libsForQt5.callPackage` with `qt6Packages.callPackage`, and in obs-studio/default.nix remove the `mkDerivation` import and use the usual `stdenv.mkDerivation` instead, and add `wrapQtAppsHook` to nativeBuildInputs
