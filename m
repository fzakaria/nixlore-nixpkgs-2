From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dockerTools: update cross compilation support of the pullImage function
Date: Sun, 21 Aug 2022 19:38:34 +0000
Message-ID: <186975.rc950890837@nixpkgs.nixlore.dev>
In-Reply-To: <186975.patch.062e9089d883@nixpkgs.nixlore.dev>
References: <186975@nixpkgs.nixlore.dev> <186975.patch.062e9089d883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186975#discussion_r950890837
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -110,8 +115,27 @@ rec {
> [...]
> +      # This function is just here to avoid having to maintain 2 pretty big error messages that are nearly identical
> +      crossCompilError = parameter:
> +        ''
> +          The `${parameter}` parameter formerly used in the `pullImage` function to cross compile container is now deprecated in favor of native nix cross compilation.
> +          As a quick fix you may want to replace 'pkgs.dockerTools.pullImage' by 'pkgs.pkgsCross.<platform>.dockerTools.pullImage' where <platform> is a valid nixpkgs host platforms.
> +          For more information, see the following links:
> +            - The official nix guide about cross compilation (https://nixos.org/guides/cross-compilation.html)
> +            - The `pullImage` function doc (https://nixos.org/manual/nixpkgs/stable/#ssec-pkgs-dockerTools-fetchFromRegistry)

```suggestion
          The `${parameter}` parameter formerly used in the `pullImage` function to cross compile container is now deprecated in favor of Nixpkgs cross compilation.
          One way to migrate is to change 'pkgs.dockerTools.pullImage' to 'pkgs.pkgsCross.<platform>.dockerTools.pullImage' where <platform> corresponds to the correct ${parameter}.
          For more information, including how to obtain `pkgs` for any combinations of parameters,
          see the following links:
            - The official nix guide about cross compilation (https://nixos.org/guides/cross-compilation.html)
            - The `pullImage` function doc (https://nixos.org/manual/nixpkgs/stable/#ssec-pkgs-dockerTools-fetchFromRegistry)
```
- native cross compilation is an oxymoron :)
- Nix itself is not aware of cross compilation
- `pkgsCross` is quite limiting, so I've expanded on that in the doc references (how to obtain `pkgs` for any combinations of parameters)
