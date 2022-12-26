From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] shellcheck: add override for newer version
Date: Mon, 26 Dec 2022 00:41:28 +0000
Message-ID: <207764.rc1057014977@nixpkgs.nixlore.dev>
In-Reply-To: <207764.rc1057013366@nixpkgs.nixlore.dev>
References: <207764@nixpkgs.nixlore.dev> <207764.rc1057013366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207764#discussion_r1057014977
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2364,5 +2364,8 @@ self: super: {
>      };
>    } super.postgrest));
>  
> +  # build newer version for `pkgs.shellcheck`
> +  ShellCheck_0_9_0 = doDistribute super.ShellCheck_0_9_0;

It's needed otherwise hydraPlatforms is `[ ]` for `pkgs.shellcheck`.
