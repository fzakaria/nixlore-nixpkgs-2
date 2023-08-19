From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] carto: use buildNpmPackage
Date: Sat, 19 Aug 2023 16:37:04 +0000
Message-ID: <249879.rc1299218888@nixpkgs.nixlore.dev>
In-Reply-To: <249879.patch.96e5dce777a5@nixpkgs.nixlore.dev>
References: <249879@nixpkgs.nixlore.dev> <249879.patch.96e5dce777a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249879#discussion_r1299218888
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/hooks/default.nix b/pkgs/build-support/node/build-npm-package/hooks/default.nix
> @@ -27,7 +27,10 @@
>    npmInstallHook = makeSetupHook
>      {
>        name = "npm-install-hook";
> -      propagatedBuildInputs = [ buildPackages.makeWrapper ];
> +      propagatedBuildInputs = [
> +        buildPackages.installShellFiles
> +        buildPackages.makeWrapper
> +      ];

I think this looks nicer:
```suggestion
      propagatedBuildInputs = with buildPackages; [
        installShellFiles
        makeWrapper
      ];
```
