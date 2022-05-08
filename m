From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] beets: major refactoring
Date: Sun, 08 May 2022 22:54:40 +0000
Message-ID: <172032.rc867551917@nixpkgs.nixlore.dev>
In-Reply-To: <172032.rc867537481@nixpkgs.nixlore.dev>
References: <172032@nixpkgs.nixlore.dev> <172032.rc867537481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172032#discussion_r867551917
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/default.nix b/pkgs/tools/audio/beets/default.nix
> @@ -1,279 +1,37 @@
> [...]
> -    license = licenses.mit;
> -    maintainers = with maintainers; [ aszlig doronbehar lovesegfault pjones ];
> -    platforms = platforms.linux;
> -  };
> -}
> +  beets-alternatives = callPackage ./plugins/alternatives.nix { beets = self.beets-minimal; };
> +  beets-copyartifacts = callPackage ./plugins/copyartifacts.nix { beets = self.beets-minimal; };
> +  beets-extrafiles = callPackage ./plugins/extrafiles.nix { beets = self.beets-minimal; };

If we end up with ``beets.beets-alternatives`` I think we could remove the second ``beets-``.
