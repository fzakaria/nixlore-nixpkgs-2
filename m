From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] tblite: init at 0.3.0
Date: Thu, 16 Mar 2023 13:42:51 +0000
Message-ID: <221291.rc1138687491@nixpkgs.nixlore.dev>
In-Reply-To: <221291.rc1138638516@nixpkgs.nixlore.dev>
References: <221291@nixpkgs.nixlore.dev> <221291.rc1138638516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221291#discussion_r1138687491
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/chemistry/tblite/python.nix b/pkgs/development/libraries/science/chemistry/tblite/python.nix
> @@ -0,0 +1,33 @@
> [...]
> +  pname = tblite.pname;
> +  version = tblite.version;
> +
> +  src = tblite.src;
> +
> +  nativeBuildInputs = [ meson ninja pkg-config ];
> +
> +  buildInputs = [ tblite ];

Now I see the recursion error of OfBorg. Didn't noticed at all, first. The issue is much simpler than this. In `python-packages.nix` i have to pass `tblite = pkgs.tblite` and `meson = pkgs.meson` instead of `super.meson`  and `super.tblite`. `super` is the python package set. Is fixed now
