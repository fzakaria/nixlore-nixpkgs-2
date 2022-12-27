From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nanosaur2: init at 2.1.0, nanosaur: fix build
Date: Tue, 27 Dec 2022 07:27:39 +0000
Message-ID: <207881.rc1057490929@nixpkgs.nixlore.dev>
In-Reply-To: <207881.rc1057411592@nixpkgs.nixlore.dev>
References: <207881@nixpkgs.nixlore.dev> <207881.rc1057411592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207881#discussion_r1057490929
X-GitHub-Login: viraptor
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

Keep in mind that each reviewer is a completely independent person. There's enough of us that we can't really talk to each other, but each one of us wants to make things as standardised and up to date to the current best practices as possible. The previous nix files may be left without updates if they're not changed for other reasons, but any changes will get questions... and finally we may just miss something that's picked up by another person. Sorry you're frustrated about the process - we're all trying to do our best here.

To avoid common issues, you can for example run the nixpkgs-hammering and resolve them before submission. Which actually I should've done as well - there's some other fixes I'll add comments for as well.
(`nix run github:jtojnar/nixpkgs-hammering nanosaur2`)
