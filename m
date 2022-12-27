From: "luxzeitlos" <luxzeitlos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nanosaur2: init at 2.1.0, nanosaur: fix build
Date: Tue, 27 Dec 2022 03:35:30 +0000
Message-ID: <207881.rc1057421228@nixpkgs.nixlore.dev>
In-Reply-To: <207881.rc1057411592@nixpkgs.nixlore.dev>
References: <207881@nixpkgs.nixlore.dev> <207881.rc1057411592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207881#discussion_r1057421228
X-GitHub-Login: luxzeitlos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/nanosaur2/default.nix b/pkgs/games/nanosaur2/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [
> +    SDL2
> +    makeWrapper
> +  ];
> +
> +  configurePhase = ''
> +    cmake -S . -B build -DCMAKE_BUILD_TYPE=Release

No, while I can't tell you why, I can tell you this does *not* work. Also whatever we change here, we should also change at nanosaur.

Generally this is getting *frustrating*! All the pangea games are basically the same, and with each PR another person reviews, and has *opinions*, and want different changes, while IMHO it really should be *always the same*. Nanosaur, Bugdom, Otto Matrix, Cro Mag Rally, and now Nanosaur2, its really all the same, but it seems we need a different `.nix` file for each.
