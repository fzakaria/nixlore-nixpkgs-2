From: "Trundle" <Trundle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumiPackages: fix cross-compilation
Date: Mon, 25 Sep 2023 20:39:52 +0000
Message-ID: <257306.rc1336366543@nixpkgs.nixlore.dev>
In-Reply-To: <257306.patch.e3034973f751@nixpkgs.nixlore.dev>
References: <257306@nixpkgs.nixlore.dev> <257306.patch.e3034973f751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257306#discussion_r1336366543
X-GitHub-Login: Trundle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pulumi-packages/base.nix b/pkgs/tools/admin/pulumi-packages/base.nix
> @@ -91,14 +90,19 @@ let
> [...]
>      inherit src version vendorHash extraLdflags;
>  
>      cmd = cmdGen;
>      pname = cmdGen;
> +
> +    subPackages = [
> +      "cmd/${cmdGen}"
> +      "cmd/${cmdRes}/generate.go"

This breaks a few plugins that don't have a `generate.go` (`pulumi-aws-native`, `pulumi-azure-native` and `pulumi-command`)
