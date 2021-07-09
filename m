From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elvis-erlang: init at 1.0.1
Date: Fri, 09 Jul 2021 01:57:13 +0000
Message-ID: <129347.rc666620714@nixpkgs.nixlore.dev>
In-Reply-To: <129347.patch.0d798e6a9366@nixpkgs.nixlore.dev>
References: <129347@nixpkgs.nixlore.dev> <129347.patch.0d798e6a9366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129347#discussion_r666620714
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/elvis-erlang/default.nix b/pkgs/development/beam-modules/elvis-erlang/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  };
> +  beamDeps = builtins.attrValues (import ./rebar-deps.nix {
> +    inherit fetchHex fetchgit fetchFromGitHub;
> +    builder = buildRebar3;
> +  });
> +  passthru.updateScript = writeScript "update.sh" ''
> +    #!/usr/bin/env nix-shell
> +    #!nix-shell -i bash -p bash common-updater-scripts git nix-prefetch-git gnutar gzip "rebar3WithPlugins {globalPlugins = [beamPackages.rebar3-nix];}"

Nice trick with the double quotes, didn't know about that.
