From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flarum, nixos/flarum: init at 0.1.0-beta.13
Date: Thu, 28 Jan 2021 02:35:57 +0000
Message-ID: <96869.rc565780131@nixpkgs.nixlore.dev>
In-Reply-To: <96869.rc480611014@nixpkgs.nixlore.dev>
References: <96869@nixpkgs.nixlore.dev> <96869.rc480611014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96869#discussion_r565780131
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/flarum.nix b/nixos/modules/services/web-apps/flarum.nix
> @@ -0,0 +1,95 @@
> [...]
> +    systemd.services.flarum-install = {
> +      description = "Flarum installation";
> +      before = [ "nginx.service" "phpfm-flarum.service" ];
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        Type = "oneshot";
> +      };
> +      script = with cfg; ''

@astro can this be resolved after doing https://github.com/NixOS/nixpkgs/pull/96869#discussion_r482613392 ?
