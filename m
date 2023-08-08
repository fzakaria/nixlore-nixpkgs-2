From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xrdp: add support for audio
Date: Tue, 08 Aug 2023 22:17:16 +0000
Message-ID: <247256.rc1287737038@nixpkgs.nixlore.dev>
In-Reply-To: <247256.rc1287545520@nixpkgs.nixlore.dev>
References: <247256@nixpkgs.nixlore.dev> <247256.rc1287545520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247256#discussion_r1287737038
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/xrdp.nix b/nixos/modules/services/networking/xrdp.nix
> @@ -103,9 +105,21 @@ in
> [...]
>          description = lib.mdDoc "The location of the config files for xrdp.";
>        };
> +
> +      extraConfDirCommands = mkOption {
> +        type = types.str;
> +        default = "";
> +        description = lib.mdDoc "Extra commands to run on the default confDir constructor";
> +      };

Well, the default options often works but what if you want to change something? The module is not RFC42 compliant so it's the least inconvenient way I found.
