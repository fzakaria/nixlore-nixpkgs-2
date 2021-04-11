From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unvanquished: init at 0.52.0
Date: Sun, 11 Apr 2021 10:01:35 +0000
Message-ID: <118921.rc611162985@nixpkgs.nixlore.dev>
In-Reply-To: <118921.rc610867434@nixpkgs.nixlore.dev>
References: <118921@nixpkgs.nixlore.dev> <118921.rc610867434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118921#discussion_r611162985
X-GitHub-Login: Mic92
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

There is also a `fetchSubmodules` parameter in `fetchFromGithHub`, which turns `fetchFromGitHub` into **surprise** fetchgit. Also it makes no difference code-wise I think it would still make sense to switch to it since becomes more obvious why it is required. Right now the motivation for using fetchgit is not clear and the same question would arise in future.
