From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add lotide, hitide and service definitions for both
Date: Thu, 24 Dec 2020 14:20:18 +0000
Message-ID: <107505.rc548542908@nixpkgs.nixlore.dev>
In-Reply-To: <107505.patch.8533f37963ca@nixpkgs.nixlore.dev>
References: <107505@nixpkgs.nixlore.dev> <107505.patch.8533f37963ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107505#discussion_r548542908
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lotide.nix b/nixos/modules/services/web-apps/lotide.nix
> @@ -0,0 +1,104 @@
> [...]
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.lotide = {
> +      description = "lotide Service";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "networking.target" ];
> +      serviceConfig = {

Some people might want a salad of `systemd` sandboxing options here. If you're unfamiliar and interested you could read up on it [here](https://www.ctrl.blog/entry/systemd-service-hardening.html). I'm not too picky, though.
