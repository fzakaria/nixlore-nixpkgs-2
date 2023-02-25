From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Build Electron from source
Date: Sat, 25 Feb 2023 18:50:38 +0000
Message-ID: <207766.rc1117962511@nixpkgs.nixlore.dev>
In-Reply-To: <207766@nixpkgs.nixlore.dev>
References: <207766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207766#discussion_r1117962511
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/electron/default.nix b/pkgs/development/tools/electron/default.nix
> @@ -1,171 +1,96 @@
> [...]
> +      cd src/electron
> +      export HOME=$NIX_BUILD_TOP/fake_home
> +      yarn config --offline set yarn-offline-mirror $yarnOfflineCache
> +      fixup_yarn_lock yarn.lock
> +      yarn install --offline --frozen-lockfile --ignore-scripts --no-progress --non-interactive
> +    )
> +
> +    (

I am a bit unsure how well error handling works in subshells. Does this properly abort if a patch cannot be applied?
