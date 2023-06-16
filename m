From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmalltalk-vm: fix evaluation on darwin
Date: Fri, 16 Jun 2023 13:11:10 +0000
Message-ID: <238053.rc1232234143@nixpkgs.nixlore.dev>
In-Reply-To: <238053.patch.bddd13ff8e1a@nixpkgs.nixlore.dev>
References: <238053@nixpkgs.nixlore.dev> <238053.patch.bddd13ff8e1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238053#discussion_r1232234143
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/opensmalltalk-vm/default.nix b/pkgs/development/compilers/opensmalltalk-vm/default.nix
> @@ -180,5 +180,7 @@ let
>  
>    platform = stdenv.targetPlatform.system;
>  in
> -  vmsByPlatform.${platform} or
> -    (throw "Unsupported platform ${platform}: only the following platforms are supported: ${builtins.attrNames vmsByPlatform}")
> +  vmsByPlatform.${platform} or throw (
> +    "Unsupported platform ${platform}: only the following platforms are supported: " +
> +    builtins.toString (builtins.attrNames vmsByPlatform)

We do not need to be afraid of lines longer than 80 characters.
