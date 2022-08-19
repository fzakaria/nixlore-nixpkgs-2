From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/komga: add module
Date: Fri, 19 Aug 2022 02:29:23 +0000
Message-ID: <186356.rc949745725@nixpkgs.nixlore.dev>
In-Reply-To: <186356.patch.98fd70a4d54d@nixpkgs.nixlore.dev>
References: <186356@nixpkgs.nixlore.dev> <186356.patch.98fd70a4d54d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186356#discussion_r949745725
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/komga.nix b/nixos/modules/services/web-apps/komga.nix
> @@ -0,0 +1,100 @@
> [...]
> +    users.groups = mkIf (cfg.group == "komga") {
> +      komga = {};
> +    };
> +
> +    users.users = mkIf (cfg.user == "komga") {
> +      komga = {
> +        group = cfg.group;
> +        shell = pkgs.bashInteractive;

Is this required?
