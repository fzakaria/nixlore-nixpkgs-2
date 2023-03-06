From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nwaku: init at 0.16.0
Date: Mon, 06 Mar 2023 21:34:43 +0000
Message-ID: <193679.rc1127057222@nixpkgs.nixlore.dev>
In-Reply-To: <193679.rc1126880038@nixpkgs.nixlore.dev>
References: <193679@nixpkgs.nixlore.dev> <193679.rc1126880038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193679#discussion_r1127057222
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/nwaku/default.nix b/pkgs/tools/security/nwaku/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +    export EXCLUDED_NIM_PACKAGES=""
> +    export NIMBLE_LINK_SCRIPT=$PWD/vendor/nimbus-build-system/scripts/create_nimble_link.sh
> +    export NIMBLE_DIR=$PWD/vendor/.nimble
> +    patchShebangs $PWD/vendor/nimbus-build-system/scripts > /dev/null
> +    for dep_dir in $(find vendor -type d -maxdepth 1); do
> +        pushd "$dep_dir" >/dev/null
> +        $NIMBLE_LINK_SCRIPT "$dep_dir"
> +        popd >/dev/null

Sure.
