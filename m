From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: Added nomachine server and rename to nomachine
Date: Fri, 14 Jan 2022 16:03:55 +0000
Message-ID: <153072.rc784963899@nixpkgs.nixlore.dev>
In-Reply-To: <153072.patch.63686e66b744@nixpkgs.nixlore.dev>
References: <153072@nixpkgs.nixlore.dev> <153072.patch.63686e66b744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153072#discussion_r784963899
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/nomachine.nix b/nixos/modules/services/admin/nomachine.nix
> @@ -0,0 +1,258 @@
> +{ config, lib, pkgs, ... }:
> +with lib;
> +let
> +  cfg = config.services.nxserver;
> +  nxserver = pkgs.nomachine;
> +
> +  preStartScript = pkgs.writeScript "nxserver-prestart" ''
> +    #!${pkgs.runtimeShell}

You can use `writeShellScript` instead and get rid of the shebang.
