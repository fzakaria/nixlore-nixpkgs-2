From: "icewind1991" <icewind1991@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openloco: init at 23.02
Date: Wed, 22 Feb 2023 18:48:35 +0000
Message-ID: <217559.rc1114808015@nixpkgs.nixlore.dev>
In-Reply-To: <217559.rc1113721807@nixpkgs.nixlore.dev>
References: <217559@nixpkgs.nixlore.dev> <217559.rc1113721807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217559#discussion_r1114808015
X-GitHub-Login: icewind1991
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openloco/default.nix b/pkgs/games/openloco/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    repo = "OpenLoco";
> +    rev = "v${version}";
> +    hash = "sha256-35g7tnKez4tnTdZzavfU+X8f3btFG6EbLkU+cqL6Qek=";
> +  };
> +
> +  # the upstream build process determines the version tag from git, since `src` is not a git checkout we just set it manually
> +  postPatch = ''
> +    substituteInPlace src/OpenLoco/src/Version.cpp --replace "#define NAME \"OpenLoco\"" '#define NAME "OpenLoco"

Changed it to a `sed` expression that should be more clear
