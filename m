From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.datadog_trace: 0.82.0 -> 0.89.0
Date: Mon, 10 Jul 2023 07:46:40 +0000
Message-ID: <242166.rc1257854388@nixpkgs.nixlore.dev>
In-Reply-To: <242166.rc1257571694@nixpkgs.nixlore.dev>
References: <242166@nixpkgs.nixlore.dev> <242166.rc1257571694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242166#discussion_r1257854388
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/datadog_trace/default.nix b/pkgs/development/php-packages/datadog_trace/default.nix
> @@ -1,22 +1,56 @@
> [...]
> +, darwin
> +}@attrs:
>  
> -buildPecl rec {
> -  pname = "ddtrace";
> -  version = "0.82.0";
> +php.buildPecl rec {
> +  stdenv = if attrs.stdenv.isDarwin then darwin.apple_sdk_11_0.stdenv else attrs.stdenv;

When I do that, I get the following:

```
❯ nix build .#php.extensions.datadog_trace -L
warning: Git tree '/home/devlin/Code/NixOS/nixpkgs' is dirty
error: Package ‘apple-framework-CoreFoundation-11.0.0’ in /nix/store/pnjm969l5vsskflcydqik3ahbch3inhh-source/pkgs/os-specific/darwin/apple-sdk-11.0/apple_sdk.nix:77 is not available on the requested hostPlatform:
         hostPlatform.config = "x86_64-unknown-linux-gnu"
         package.meta.platforms = [
           "x86_64-darwin"
           "i686-darwin"
           "aarch64-darwin"
           "armv7a-darwin"
         ]
         package.meta.badPlatforms = [ ]
       , refusing to evaluate.

       a) To temporarily allow packages that are unsupported for this system, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1

        Note: For `nix shell`, `nix build`, `nix develop` or any other Nix 2.4+
        (Flake) command, `--impure` must be passed in order to read this
        environment variable.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnsupportedSystem = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnsupportedSystem = true; }
       to ~/.config/nixpkgs/config.nix.
(use '--show-trace' to show detailed location information)
~/C/N/nixpkgs > php/extensions/bump-datadog-trace +1 -1 [!] ✘ 
```
