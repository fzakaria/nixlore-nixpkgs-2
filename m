From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keter: init at 2.0.1
Date: Wed, 18 May 2022 14:18:58 +0000
Message-ID: <162484.rc875958738@nixpkgs.nixlore.dev>
In-Reply-To: <162484.r977050757@nixpkgs.nixlore.dev>
References: <162484@nixpkgs.nixlore.dev> <162484.r977050757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162484#discussion_r875958738
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/keter/config.nix b/nixos/modules/services/web-servers/keter/config.nix
> @@ -0,0 +1,74 @@
> [...]
> +      mkdir -p ${incoming}
> +      { tail -F /opt/keter/log/keter/current.log -n 0 & ${keter}/bin/keter ${globalKeterConfigFile}; }
> +    '';
> +    wantedBy = [ "multi-user.target" "nginx.service" ];
> +
> +    serviceConfig = {
> +      Restart="always";
> +      RestartSec="10s";

Run `nixpkgs-fmt`
