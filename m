From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dconf: support generating from attrs
Date: Tue, 13 Jun 2023 01:14:05 +0000
Message-ID: <234615.rc1227400847@nixpkgs.nixlore.dev>
In-Reply-To: <234615.patch.038d78d4ce9f@nixpkgs.nixlore.dev>
References: <234615@nixpkgs.nixlore.dev> <234615.patch.038d78d4ce9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234615#discussion_r1227400847
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dconf.nix b/nixos/modules/programs/dconf.nix
> @@ -1,55 +1,174 @@
> [...]
> +              };
> +            };
> +          })
> +        ]);
> +        description = lib.mdDoc "Attrset of dconf profiles.";
> +      };
> +
> +      defaultProfile = lib.mkOption {

Do we need this option? If someone really needs it, they can always just use `environment.sessionVariables.DCONF_PROFILE`. But they probably just want to modify the `user` profile instead. Environment variables are always pain since they cannot be updated without re-logging in.
