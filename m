From: "xdHampus" <xdHampus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uhexen2: init at 1.5.9
Date: Sat, 03 Apr 2021 16:37:40 +0000
Message-ID: <118368.rc606683752@nixpkgs.nixlore.dev>
In-Reply-To: <118368.rc606508794@nixpkgs.nixlore.dev>
References: <118368@nixpkgs.nixlore.dev> <118368.rc606508794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118368#discussion_r606683752
X-GitHub-Login: xdHampus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/uhexen2/default.nix b/pkgs/games/uhexen2/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +    make -C engine/hexenworld/client glhw
> +    make -C engine/hexenworld/client clean
> +    make -C engine/hexenworld/client hw
> +    make -C engine/hexenworld/server
> +
> +    make -C h2patch/
> +  '';

Tried to modify it such that the directories containing the makefiles, and their specific arguments, are declared in preBuild. I also changed the buildPhase to be more similar to the one within stdenv. However, I don't think it's particularly more simple. What do you think of the new approach?
