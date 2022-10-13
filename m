From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] GitHub runners: configurable user, environment, and service overrides + multiple runners
Date: Thu, 13 Oct 2022 15:36:10 +0000
Message-ID: <176691.rc994812986@nixpkgs.nixlore.dev>
In-Reply-To: <176691.patch.5221e7af04db@nixpkgs.nixlore.dev>
References: <176691@nixpkgs.nixlore.dev> <176691.patch.5221e7af04db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176691#discussion_r994812986
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/github-runner.nix b/nixos/modules/services/continuous-integration/github-runner.nix
> @@ -1,396 +1,28 @@
> [...]
> +{
> +  options.services.github-runner = import ./github-runner/options.nix args;
>  
>    config = mkIf cfg.enable {
>      warnings = optionals (isStorePath cfg.tokenFile) [
>        ''
> -        `services.github-runner.tokenFile` points to the Nix store and, therefore, is world-readable.
> +        `services.${svgName}.tokenFile` points to the Nix store and, therefore, is world-readable.

```suggestion
        `services.${svcName}.tokenFile` points to the Nix store and, therefore, is world-readable.
```
