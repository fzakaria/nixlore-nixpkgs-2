From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Wed, 19 Oct 2022 11:55:43 +0000
Message-ID: <189539.rc999340646@nixpkgs.nixlore.dev>
In-Reply-To: <189539.rc990435692@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.rc990435692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r999340646
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/default.nix b/pkgs/build-support/node/build-npm-package/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    inherit src srcs sourceRoot patches;
> +    name = "${name}-npm-deps";
> +    hash = npmDepsHash;
> +  };
> +
> +  inherit (npmHooks.override { inherit nodejs; }) npmConfigHook npmBuildHook npmInstallHook;
> +in
> +stdenv.mkDerivation (args // {

I'm really not sure. I think the hook taking arguments is much clearer. However it is a new way of doing things, and in the [Nixpkgs Architecture Team](https://nixos.org/community/teams/nixpkgs-architecture.html) there have been discussions around improving the state-of-the art for this kind of thing, so it would be a shame for this somewhat new idea to be invalidated soonish. But then again, hooks taking arguments isn't a revolutionary new idea, it's just combining existing mechanisms in a new way. And btw, there's at least one hook and one usage of that hook which does take arguments: https://github.com/NixOS/nixpkgs/blob/678b994771c7fadfb3d7d3d96ee63fdf6fc574d0/pkgs/tools/filesystems/ceph/default.nix#L159
