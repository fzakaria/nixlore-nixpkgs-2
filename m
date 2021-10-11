From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/git: add lfs option to allow enabling and installing lfs easily
Date: Mon, 11 Oct 2021 13:32:36 +0000
Message-ID: <141255.rc726122040@nixpkgs.nixlore.dev>
In-Reply-To: <141255.rc726119353@nixpkgs.nixlore.dev>
References: <141255@nixpkgs.nixlore.dev> <141255.rc726119353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141255#discussion_r726122040
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/git.nix b/nixos/modules/programs/git.nix
> @@ -31,15 +31,40 @@ in
> [...]
> +      lfs = {
> +        enable = mkEnableOption "git-lfs";
> +
> +        package = mkOption {
> +          type = types.package;
> +          default = pkgs.git-lfs;
> +          defaultText = literalExpression "pkgs.git-lfs";
> +          example = literalExpression "pkgs.git-lfs1";

It's the only alternative package I could find. I guess removing the example is better than a misleading one, so I'll remove it.
