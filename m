From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/service/languagetool: init
Date: Sat, 20 Aug 2022 14:53:30 +0000
Message-ID: <187147.rc950704097@nixpkgs.nixlore.dev>
In-Reply-To: <187147.rc949659571@nixpkgs.nixlore.dev>
References: <187147@nixpkgs.nixlore.dev> <187147.rc949659571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187147#discussion_r950704097
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/languagetool.nix b/nixos/modules/services/misc/languagetool.nix
> @@ -0,0 +1,82 @@
> [...]
> +    environment.etc."languagetool.conf".text = cfg.configuration;
> +
> +    systemd.services.languagetool =  {
> +      description = "LanguageTool HTTP server";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" ];
> +      serviceConfig = {
> +        DynamicUser = true;

I'll add them.
