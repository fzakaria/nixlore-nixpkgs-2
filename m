From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nwaku: init at 0.16.0
Date: Mon, 06 Mar 2023 22:10:40 +0000
Message-ID: <193679.rc1127089342@nixpkgs.nixlore.dev>
In-Reply-To: <193679.rc1126879660@nixpkgs.nixlore.dev>
References: <193679@nixpkgs.nixlore.dev> <193679.rc1126879660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193679#discussion_r1127089342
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

It's necessary because of this:
https://github.com/status-im/nimbus-build-system/blob/95afb33019ecf5da84f28c8cbb0dc9e5716129ff/scripts/create_nimble_link.sh#L15

Don't ask, I didn't write that...
