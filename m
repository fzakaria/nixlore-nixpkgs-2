From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] BaGet package and service
Date: Sat, 08 Jan 2022 17:11:56 +0000
Message-ID: <154013.rc780687159@nixpkgs.nixlore.dev>
In-Reply-To: <154013.rc780686461@nixpkgs.nixlore.dev>
References: <154013@nixpkgs.nixlore.dev> <154013.rc780686461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154013#discussion_r780687159
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/baget.nix b/nixos/modules/services/web-apps/baget.nix
> @@ -0,0 +1,104 @@
> [...]
> +        WorkingDirectory = "/var/lib/baget";
> +        DynamicUser = true;
> +        PermissionsStartOnly = true;
> +        StateDirectory = "baget";
> +        StateDirectoryMode = "0700";
> +      };
> +      preStart = ''
> +        sed "s,REPLACE_WITH_API_KEY,$(cat ${cfg.apiKeyFile})," ${configFile} > /var/lib/baget/appsettings.json

Didn't know it exists! I'll try it out.
