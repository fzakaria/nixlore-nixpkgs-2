From: "gridbugs" <gridbugs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Init bsnes hd
Date: Fri, 23 Jul 2021 12:56:59 +0000
Message-ID: <130166.rc675543726@nixpkgs.nixlore.dev>
In-Reply-To: <130166.rc674720399@nixpkgs.nixlore.dev>
References: <130166@nixpkgs.nixlore.dev> <130166.rc674720399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130166#discussion_r675543726
X-GitHub-Login: gridbugs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/bsnes-hd/default.nix b/pkgs/misc/emulators/bsnes-hd/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +    # During `make install` on macos the Makefile wants to move the .app into
> +    # the current user's home directory. This patches the Makefile such that
> +    # the .app ends up in $(prefix)/Applications. The $(prefix) variable will
> +    # be set to $out, so this will result in the .app ending up in the
> +    # Applications directory in the current nix profile.
> +    ./macos-copy-app-to-prefix.patch
> +  ];

fixed and squashed
