From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Sat, 03 Sep 2022 17:50:58 +0000
Message-ID: <189539.rc962185831@nixpkgs.nixlore.dev>
In-Reply-To: <189539.patch.c95adb6a5b38@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.patch.c95adb6a5b38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r962185831
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/hooks/default.nix b/pkgs/build-support/node/build-npm-package/hooks/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    { };
> +
> +  npmInstallHook = callPackage
> +    ({ python3, makeWrapper }:
> +      makeSetupHook
> +        {
> +          name = "npm-install-hook";
> +          deps = [ nodejs python3 makeWrapper ];

Have you tested cross with this? IIRC `makeWrapper` in `makeSetupHook.deps` can cause problems.
