From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nwaku: init at 0.16.0
Date: Mon, 06 Mar 2023 21:34:32 +0000
Message-ID: <193679.rc1127057071@nixpkgs.nixlore.dev>
In-Reply-To: <193679.rc1126879660@nixpkgs.nixlore.dev>
References: <193679@nixpkgs.nixlore.dev> <193679.rc1126879660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193679#discussion_r1127057071
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/nwaku/default.nix b/pkgs/tools/security/nwaku/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +  # Use available Nim and avoid recompiling Nim for every build.
> +  makeFlags = makeTargets ++ [ "USE_SYSTEM_NIM=1" ];
> +
> +  # Generate vendor/.nimble contents with correct paths.
> +  configurePhase = ''
> +    runHook preConfigure
> +    export HOME=$PWD
> +    export PWD_CMD=$(which pwd)

It's necessary to make the `create_nimble_link.sh` script work.
