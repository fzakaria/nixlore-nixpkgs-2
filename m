From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] buildRustPackage: factor out cargoCheckHook and cargoInstallHook
Date: Tue, 16 Feb 2021 06:22:22 +0000
Message-ID: <113193.rc576573940@nixpkgs.nixlore.dev>
In-Reply-To: <113193.patch.1df80d2bade9@nixpkgs.nixlore.dev>
References: <113193@nixpkgs.nixlore.dev> <113193.patch.1df80d2bade9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113193#discussion_r576573940
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/cargo-check-hook.sh b/pkgs/build-support/rust/hooks/cargo-check-hook.sh
> @@ -0,0 +1,41 @@
> [...]
> +              -j $NIX_BUILD_CORES \
> +              ${argstr} -- \
> +              --test-threads=${threads} \
> +              ${checkFlags} \
> +              ${checkFlagsArray+"${checkFlagsArray[@]}"}
> +    )
> +
> +    if [[ ! -z "${buildAndTestSubdir-}" ]]; then

```suggestion
    if [[ -n "${buildAndTestSubdir-}" ]]; then
```
