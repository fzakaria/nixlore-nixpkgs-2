From: "WickedSmoke" <WickedSmoke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xu4: init at 1.4.3
Date: Thu, 05 Oct 2023 01:10:30 +0000
Message-ID: <181866.rc1346652735@nixpkgs.nixlore.dev>
In-Reply-To: <181866@nixpkgs.nixlore.dev>
References: <181866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181866#discussion_r1346652735
X-GitHub-Login: WickedSmoke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xu4/default.nix b/pkgs/games/xu4/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +
> +    # disable git submodule init as part of build
> +    sed --in-place 's/^\s*git submodule.*//g' src/Makefile.common
> +  '';
> +
> +  enableParallelBuilding = true;
> +
> +  buildInputs = [

The allegro5 and libxml2 inputs are not needed here (or in the list above).
