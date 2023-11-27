From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/flake: set up NIX_PATH and system flake registry automatically
Date: Mon, 27 Nov 2023 18:41:56 +0000
Message-ID: <254405.c1828412692@nixpkgs.nixlore.dev>
In-Reply-To: <254405@nixpkgs.nixlore.dev>
References: <254405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254405#issuecomment-1828412692
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shouldn't home-manager be able to do the same? One of the `nixpkgs` definitions would win (home-manager's?). Perhaps if we end up doing something like this, it should be `nixos-nixpkgs` or `system-nixpkgs` instead of just `nixpkgs`.

I don't think so. That makes it more confusing because `nixpkgs` will continue to resolve to different unrelated things day by day, and every guide would need to be adapted to NixOS in the same way it's incredibly confusing that sometimes by default NixOS would put nixpkgs in the resolve path as `<nixos>`.

> That way home-manager can do the same (e.g. `home-nixpkgs`) without conflict.

If our users are doing something so contrived, I expect they're doing it on purpose and they can do it themselves pretty easily. The worst that will happen is that NIX_PATH and the flake registry are defined by home manager and override the NixOS ones.

> Still a bit misleading though, because the actual system may have overlays, which are not included in the `system-nixpkgs` flakeref.

I don't think overlays represent a worsening of the confusing status quo. As it stands today, putting stuff into `nixpkgs.overlays` merely changes the nixpkgs in the active NixOS evaluation and doesn't save them anywhere, based on my limited grepping. When you import `<nixpkgs>` on such a system, you don't receive the overlays. I think that the intuitive expectation is that a flake ref will not get you overlays either.

But there's nothing preventing us, in the future, from writing the necessary really evil code to make overlays work and putting it behind a non default option. (I'm not totally sure where to even begin but probably generating flake sources that reference the actual system nixpkgs (but that doesn't even work because of references to path objects in the nix sources of such), but I must reiterate that this feature already doesn't exist today).
