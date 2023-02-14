From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Tue, 14 Feb 2023 14:24:40 +0000
Message-ID: <216245.rc1105892853@nixpkgs.nixlore.dev>
In-Reply-To: <216245.rc1105881043@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.rc1105881043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r1105892853
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/linux-enable-ir-emitter.nix b/nixos/modules/services/misc/linux-enable-ir-emitter.nix
> @@ -0,0 +1,58 @@
> [...]
> +  };
> +
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [ cfg.package ];
> +
> +    powerManagement.resumeCommands = "${lib.getExe cfg.package} run";
> +
> +    systemd.services.linux-enable-ir-emitter =

You may be right, but I couldn't test this properly, as PAM doesn't use Howdy in this state of the module. I want to get that fixed first, and then do further testing.
