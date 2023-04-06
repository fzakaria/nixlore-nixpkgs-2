From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix pkgsMusl
Date: Thu, 06 Apr 2023 09:25:10 +0000
Message-ID: <224947.rc1159526027@nixpkgs.nixlore.dev>
In-Reply-To: <224947.patch.3778e07994ec@nixpkgs.nixlore.dev>
References: <224947@nixpkgs.nixlore.dev> <224947.patch.3778e07994ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224947#discussion_r1159526027
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -322,11 +322,11 @@ in
> [...]
>      assert            isFromBootstrapFiles prevStage.gnugrep;
> +    assert isBuiltByBootstrapFilesCompiler prevStage.patchelf;
>      stageFun prevStage {
>        name = "bootstrap-stage-xgcc";
>        overrides = final: prev: {
> -        inherit (prevStage) ccWrapperStdenv coreutils gnugrep gettext bison texinfo zlib gnum4 perl;
> -        patchelf = bootstrapTools;
> +        inherit (prevStage) ccWrapperStdenv coreutils gnugrep gettext bison texinfo zlib gnum4 perl patchelf;

I guess it's this change that's causing rebuilds on glibc.
