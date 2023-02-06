From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bambootracker: 0.6.0 -> 0.6.1
Date: Mon, 06 Feb 2023 16:36:07 +0000
Message-ID: <214913.c1419379979@nixpkgs.nixlore.dev>
In-Reply-To: <214913@nixpkgs.nixlore.dev>
References: <214913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214913#issuecomment-1419379979
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`darwin.apple_sdk_11_0.stdenv` hint helps, code suggestions do not: `wrapQtApp` is called manually in `postInstall` on Darwin to wrap the binary inside the app bundle instead of the symlink to it in `bin`. That way both `open -a BambooTracker.app` and `BambooTracker` work. The binary that gets launched is definitely wrapped the same way `wrapQtAppsHook` would do it:

![Screenshot_macOS_2023-02-06_17:20:49](https://user-images.githubusercontent.com/23431373/217026287-fb959ec6-e4eb-4d11-816e-e4ff03c118a4.png)

I also cannot launch `ptcollab` or `neovim-qt` on master (https://github.com/NixOS/nixpkgs/commit/0406afa8c713de794aa2fb5d42834ec9b2b1e8e0) anymore, same error. My channel is at https://github.com/NixOS/nixpkgs/commit/293a28df6d7ff3dec1e61e37cc4ee6e6c0fb0847 and all 3 applications work there.
