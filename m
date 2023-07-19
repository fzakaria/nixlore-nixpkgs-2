From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zigHook: init
Date: Wed, 19 Jul 2023 14:00:31 +0000
Message-ID: <242397.rc1268122363@nixpkgs.nixlore.dev>
In-Reply-To: <242397.patch.8edba568c6df@nixpkgs.nixlore.dev>
References: <242397@nixpkgs.nixlore.dev> <242397.patch.8edba568c6df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242397#discussion_r1268122363
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/setup-hook.sh b/pkgs/development/compilers/zig/setup-hook.sh
> @@ -0,0 +1,90 @@
> [...]
> +    local flagsArray=(
> +        "${zigDefaultFlagsArray[@]}"
> +        $zigBuildFlags "${zigBuildFlagsArray[@]}"
> +        $zigInstallFlags "${zigInstallFlagsArray[@]}"
> +    )
> +
> +    if [ -z "${dontAddPrefix-}" ]; then
> +        # Zig does not recognize `--prefix=/dir/`, only `--prefix /dir/`

@andrewrk is there any rationale for this, specifically? Some flags use the format `--x=y` but others insist on `--x y`.
