From: "necessarily-equal" <necessarily-equal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unvanquished: init at 0.52.0
Date: Fri, 09 Apr 2021 20:49:23 +0000
Message-ID: <118921.rc610897558@nixpkgs.nixlore.dev>
In-Reply-To: <118921.rc610867434@nixpkgs.nixlore.dev>
References: <118921@nixpkgs.nixlore.dev> <118921.rc610867434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118921#discussion_r610897558
X-GitHub-Login: necessarily-equal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/unvanquished/default.nix b/pkgs/games/unvanquished/default.nix
> @@ -0,0 +1,139 @@
> [...]
> +    };
> +
> +# this really is the daemon game engine, the game itself is in the assets
> +in stdenv.mkDerivation rec {
> +  name = "unvanquished-${version}";
> +  inherit version;
> +  inherit binary-deps-version;
> +  src = fetchgit {

I can't really use fetchFromGitHub here, because there are more than 5 submodules that would need to be handled manually otherwise.
