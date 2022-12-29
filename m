From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: remove `inherit (darwin)` in all-packages.nix
Date: Thu, 29 Dec 2022 17:42:15 +0000
Message-ID: <207899.rc1059077963@nixpkgs.nixlore.dev>
In-Reply-To: <207899.patch.54b62afa7d40@nixpkgs.nixlore.dev>
References: <207899@nixpkgs.nixlore.dev> <207899.patch.54b62afa7d40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207899#discussion_r1059077963
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/brev-cli/default.nix b/pkgs/development/misc/brev-cli/default.nix
> @@ -1,8 +1,11 @@
> [...]
> +, buildGo118Module
>  , fetchFromGitHub
>  }:
>  
> +let
> +  buildGoModule = buildGo118Module; # build fails with 1.19
> +in
>  buildGoModule rec {

might be better to not have an override and call `buildGo118Module` explicitly, but keep the comment
