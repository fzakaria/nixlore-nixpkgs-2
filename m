From: "maxaudron" <maxaudron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/quassel: refactor quassel service
Date: Wed, 01 Nov 2023 13:52:26 +0000
Message-ID: <259357.rc1378831345@nixpkgs.nixlore.dev>
In-Reply-To: <259357.rc1358050356@nixpkgs.nixlore.dev>
References: <259357@nixpkgs.nixlore.dev> <259357.rc1358050356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259357#discussion_r1378831345
X-GitHub-Login: maxaudron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/quassel.nix b/nixos/modules/services/networking/quassel.nix
> @@ -10,89 +10,406 @@ let
> [...]
> +              };
> +            };
> +
> +            logLevel = mkOption {
> +              type = types.enum [ "Debug" "Info" "Warning" "Error" ];
> +              default = "Info";
> +              description = ''
> +                Supports one of Debug|Info|Warning|Error;

Changed the description to a generated one. There is sadly no information on what the log levels exactly do. And the previous description was pulled straight out of the --help :/
