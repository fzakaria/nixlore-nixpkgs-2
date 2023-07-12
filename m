From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zigHook: init
Date: Wed, 12 Jul 2023 13:52:06 +0000
Message-ID: <242397.rc1261215310@nixpkgs.nixlore.dev>
In-Reply-To: <242397.patch.8edba568c6df@nixpkgs.nixlore.dev>
References: <242397@nixpkgs.nixlore.dev> <242397.patch.8edba568c6df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242397#discussion_r1261215310
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/setup-hook.sh b/pkgs/development/compilers/zig/setup-hook.sh
> @@ -0,0 +1,74 @@
> [...]
> +
> +addEnvHooks "$targetOffset" zigSetGlobalCacheDir
> +
> +if [ -z "${dontUseZigBuild-}" -a -z "${buildPhase-}" ]; then
> +    buildPhase=zigBuildPhase
> +fi
> +
> +if [ -z "${dontUseZigCheck-}" -a -z "${checkPhase-}" ]; then

shellcheck seems to like this better
```suggestion
if [ -z "${dontUseZigCheck-}" ] && [ -z "${checkPhase-}" ]; then
```
