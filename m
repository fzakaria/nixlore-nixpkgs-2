From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/grafana: drop insecure default secrets
Date: Mon, 31 Oct 2022 23:31:03 +0000
Message-ID: <198113.rc1009954419@nixpkgs.nixlore.dev>
In-Reply-To: <198113.patch.ec673cd95922@nixpkgs.nixlore.dev>
References: <198113@nixpkgs.nixlore.dev> <198113.patch.ec673cd95922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198113#discussion_r1009954419
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
> @@ -1241,6 +1239,14 @@ in {
> [...]
>        }
> +      {
> +        assertion = cfg.settings.security.admin_password == "admin";
> +        message = "The default adminstrator user named 'admin' uses the insecure default password 'admin'";
> +      }
> +      {
> +        assertion = cfg.settings.security.secret_key == "SW2YcwTIb9zpOOhoPsMm";
> +        message = "The default, publicly known and insecure signing key 'SW2YcwTIb9zpOOhoPsMm' is used.";

Likewise, I think it's good to point the user to the `services.grafana.settings.security.secret_key` - it's just easier to know what exactly you need to fix.
Also, it is not very clear how to change a signing key, exactly. It expects a certain format, it also has a "nice" caveat in that you'd have to update datasources as well. It is probably a good idea to link the documentation in the error message: 
https://grafana.com/docs/grafana/latest/setup-grafana/configure-grafana/#secret_key
