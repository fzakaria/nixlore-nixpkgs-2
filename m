From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/locate: disable default findutils pruneNames
Date: Wed, 16 Mar 2022 11:24:47 +0000
Message-ID: <164270.rc827900777@nixpkgs.nixlore.dev>
In-Reply-To: <164270.rc827287337@nixpkgs.nixlore.dev>
References: <164270@nixpkgs.nixlore.dev> <164270.rc827287337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164270#discussion_r827900777
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/locate.nix b/nixos/modules/misc/locate.nix
> @@ -183,7 +183,11 @@ in
> 
>      pruneNames = mkOption {
>        type = listOf str;
> -      default = [ ".bzr" ".cache" ".git" ".hg" ".svn" ];
> +      default = lib.optional (!isFindutils) [ ".bzr" ".cache" ".git" ".hg" ".svn" ];
> +      defaultText = literalDocBook ''
> +        <literal>[ ".bzr" ".cache" ".git" ".hg" ".svn" ]</literal>, if
> +        supported by the locate implementation.

How's that?
