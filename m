From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitea: new options and settings refactor
Date: Sat, 17 Dec 2022 22:57:35 +0000
Message-ID: <206179.rc1051494501@nixpkgs.nixlore.dev>
In-Reply-To: <206179.rc1051490578@nixpkgs.nixlore.dev>
References: <206179@nixpkgs.nixlore.dev> <206179.rc1051490578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206179#discussion_r1051494501
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -203,55 +220,18 @@ in
> [...]
> -      staticRootPath = mkOption {
> -        type = types.either types.str types.path;
> -        default = gitea.data;
> -        defaultText = literalExpression "package.data";
> -        example = "/var/lib/gitea/data";
> -        description = lib.mdDoc "Upper level of template and static files path.";
> +        visible = false;
> +        description = lib.mdDoc ''Exists for backwards compatibility. Use `settings.server.PROTOCOL = "http+unix";'';

I added a warning if it's used. Is there something else I need to do?
