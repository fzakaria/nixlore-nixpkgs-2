From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zigHook: init
Date: Wed, 12 Jul 2023 13:33:55 +0000
Message-ID: <242397.rc1261189340@nixpkgs.nixlore.dev>
In-Reply-To: <242397.patch.8edba568c6df@nixpkgs.nixlore.dev>
References: <242397@nixpkgs.nixlore.dev> <242397.patch.8edba568c6df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242397#discussion_r1261189340
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/setup-hook.sh b/pkgs/development/compilers/zig/setup-hook.sh
> @@ -0,0 +1,74 @@
> [...]
> +    zig build install $zigBuildFlags "${zigBuildFlagsArray[@]}" $zigInstallFlags "${zigInstallFlagsArray[@]}"
> +
> +    runHook postInstall
> +}
> +
> +addEnvHooks "$targetOffset" zigSetGlobalCacheDir
> +
> +if [ -z "${dontUseZigBuild-}" -a -z "${buildPhase-}" ]; then

just a suggestion, I feel like this could be shorter, same suggestion for the other `dontUse` options

```suggestion
if [ -z "${dontZigBuild-}" -a -z "${buildPhase-}" ]; then
```
