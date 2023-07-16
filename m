From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.pydantic-core: init at 2.1.3
Date: Sun, 16 Jul 2023 13:12:29 +0000
Message-ID: <242543.rc1264682356@nixpkgs.nixlore.dev>
In-Reply-To: <242543@nixpkgs.nixlore.dev>
References: <242543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242543#discussion_r1264682356
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/maturin-build-hook.sh b/pkgs/build-support/rust/hooks/maturin-build-hook.sh
> @@ -34,6 +32,9 @@ maturinBuildHook() {
>      mkdir -p dist
>      mv target/wheels/*.whl dist/
>  
> +    # These are python build hooks and may depend on ./dist
> +    runHook postBuild
> +

One example (and the one triggering this fix, here): [python-relax-deps-hook](https://github.com/NixOS/nixpkgs/blob/9e17672672a9906a9f313601c6301d4ac7f95580/pkgs/development/interpreters/python/hooks/python-relax-deps-hook.sh#L78), which is a  `postBuild` hook.
