From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] resholve: mark it as knownVulnerabilities, allow resholve-utils usage
Date: Tue, 10 Jan 2023 18:47:33 +0000
Message-ID: <210078.rc1066177168@nixpkgs.nixlore.dev>
In-Reply-To: <210078.rc1066172157@nixpkgs.nixlore.dev>
References: <210078@nixpkgs.nixlore.dev> <210078.rc1066172157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210078#discussion_r1066177168
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/default.nix b/pkgs/development/misc/resholve/default.nix
> @@ -98,6 +43,8 @@ rec {
>    # funcs to validate and phrase invocations of resholve
>    # and use those invocations to build packages
>    resholve-utils = callPackage ./resholve-utils.nix {
> -    inherit resholve;
> +    # we can still use resholve-utils without triggering a security warn
> +    # this is safe since we will only use `resholve` at build time
> +    resholve = removeKnownVulnerabilities resholve;

Not really, the reason is messy because Python also needs to bootstrap itself it seems, so we need to override both `pkgs.python27` and `pkgsBuildHost.python27`.

Also, we need a custom `python27` in `oildev`.
