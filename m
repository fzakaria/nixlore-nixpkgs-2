From: "Trundle" <Trundle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumiPackages: fix cross-compilation
Date: Mon, 23 Oct 2023 10:14:17 +0000
Message-ID: <257306.rc1368436786@nixpkgs.nixlore.dev>
In-Reply-To: <257306.patch.e3034973f751@nixpkgs.nixlore.dev>
References: <257306@nixpkgs.nixlore.dev> <257306.patch.e3034973f751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257306#discussion_r1368436786
X-GitHub-Login: Trundle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pulumi-packages/base.nix b/pkgs/tools/admin/pulumi-packages/base.nix
> @@ -109,15 +114,19 @@ mkBasePackage ({
> [...]
>    postConfigure = ''
>      pushd ..
> -
> -    chmod +w sdk/
> -    ${cmdGen} schema
> -
> +    chmod +w sdk
> +    ${cmdGen} ${cmdGenArgs}

I find the distinction between `cmdGen` and `cmdGenArgs` a bit artificial. How about merging this into one attribute? It would also enable to have more than one command in the generate build step (e.g. for newer versions of `pulumi-azure-native`, see #260456)
