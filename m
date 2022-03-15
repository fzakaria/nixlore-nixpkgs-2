From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/locate: disable default findutils pruneNames
Date: Tue, 15 Mar 2022 18:22:02 +0000
Message-ID: <164270.rc827287337@nixpkgs.nixlore.dev>
In-Reply-To: <164270.patch.a65930ca21b1@nixpkgs.nixlore.dev>
References: <164270@nixpkgs.nixlore.dev> <164270.patch.a65930ca21b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164270#discussion_r827287337
X-GitHub-Login: SuperSandro2000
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

I think we should include that findutils is the only locate implementation not supporting this.
