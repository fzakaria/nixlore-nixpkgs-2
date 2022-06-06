From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] healthchecks: init at 2.2.1
Date: Mon, 06 Jun 2022 11:08:14 +0000
Message-ID: <175919.rc890046939@nixpkgs.nixlore.dev>
In-Reply-To: <175919.rc889600753@nixpkgs.nixlore.dev>
References: <175919@nixpkgs.nixlore.dev> <175919.rc889600753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175919#discussion_r890046939
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/healthchecks.nix b/nixos/modules/services/web-apps/healthchecks.nix
> @@ -0,0 +1,184 @@
> [...]
> +  } // cfg.extraConfig;
> +
> +  environmentFile = pkgs.writeText "healthchecks-environment" (lib.generators.toKeyValue {} environment);
> +
> +  healthchecksManageScript = with pkgs; (writeShellScriptBin "healthchecks" ''
> +    sudo -u healthchecks sh <<EOF
> +      export $(cat ${environmentFile} | xargs);
> +      ${pkg}/bin/healthchecks $@

Yes, the outer shell does or did. Just pushed a proposal which is even uglier, but allows us keeping the quotes. Not sure if that's an improved compared to the version without quotes, but it seems to work.
