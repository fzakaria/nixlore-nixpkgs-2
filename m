From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Setuptools rust hook for cross compilation
Date: Fri, 14 Apr 2023 08:41:48 +0000
Message-ID: <212795.rc1166502806@nixpkgs.nixlore.dev>
In-Reply-To: <212795.patch.9d663f7fcd1f@nixpkgs.nixlore.dev>
References: <212795@nixpkgs.nixlore.dev> <212795.patch.9d663f7fcd1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212795#discussion_r1166502806
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/setuptools-rust-hook.sh b/pkgs/development/interpreters/python/hooks/setuptools-rust-hook.sh
> @@ -0,0 +1,18 @@
> +echo "Sourcing setuptools-rust-hook"
> +
> +setuptoolsRustSetup() {
> +    # This can work only if rustPlatform.cargoSetupHook is also included
> +    if ! command -v cargoSetupPostPatchHook >/dev/null; then

```suggestion
    if ! type cargoSetupPostPatchHook 2>/dev/null >/dev/null; then
```
command only really works correct with entries in PATH and has rather weird behaviors with shell functions. type is a bit more robust
