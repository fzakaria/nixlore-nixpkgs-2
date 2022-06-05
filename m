From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] healthchecks: init at 2.2.1
Date: Sun, 05 Jun 2022 09:13:04 +0000
Message-ID: <175919.rc889669929@nixpkgs.nixlore.dev>
In-Reply-To: <175919.rc889600748@nixpkgs.nixlore.dev>
References: <175919@nixpkgs.nixlore.dev> <175919.rc889600748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175919#discussion_r889669929
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/healthchecks.nix b/nixos/modules/services/web-apps/healthchecks.nix
> @@ -0,0 +1,184 @@
> [...]
> +    REGISTRATION_OPEN = boolToPython cfg.registrationOpen;
> +  } // cfg.extraConfig;
> +
> +  environmentFile = pkgs.writeText "healthchecks-environment" (lib.generators.toKeyValue {} environment);
> +
> +  healthchecksManageScript = with pkgs; (writeShellScriptBin "healthchecks" ''
> +    sudo -u healthchecks sh <<EOF
> +      export $(cat ${environmentFile} | xargs);

I think it's good enough for this use-case. Quoting values written to the environmentFile would be a good practice, but I am not sure if this simple service module is the right place for it. I've been surprised that there didn't seem to be a function to write an environmentFile with quoted values already in nixpkgs, but maybe I just missed it? :thinking:
