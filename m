From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/synergy: add encryption support to server
Date: Wed, 09 Jun 2021 11:34:54 +0000
Message-ID: <125002.rc648215710@nixpkgs.nixlore.dev>
In-Reply-To: <125002.rc643085614@nixpkgs.nixlore.dev>
References: <125002@nixpkgs.nixlore.dev> <125002.rc643085614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125002#discussion_r648215710
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/synergy.nix b/nixos/modules/services/misc/synergy.nix
> @@ -70,6 +70,26 @@ in
> [...]
> +              a valid product key.
> +            '';
> +          };
> +
> +          cert = mkOption {
> +            type = types.nullOr types.path;
> +            default = null;
> +            example = ~/.synergy/SSL/Synergy.pem;

Does `home-manager` have a `synergy` module? Keep in mind this module produces `systemd` **user** services... so whatever value you specify here applies to all users on a system. You might run a single user system, but you shouldn't pretend everyone else does. So what makes more sense? I'm not sure. This type of stuff usually goes into `home-manager` instead.

You could make an argument both ways, but I think I might agree with @SuperSandro2000 that an absolute path might be a better general example. It is just an example though... so don't stress out too much about it, it doesn't matter too much either way :smile: 

`types.str` sounds good :+1:
