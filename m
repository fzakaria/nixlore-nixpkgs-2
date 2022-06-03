From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] healthchecks: init at 2.2.1
Date: Fri, 03 Jun 2022 11:15:19 +0000
Message-ID: <175919.rc888850669@nixpkgs.nixlore.dev>
In-Reply-To: <175919.rc888847634@nixpkgs.nixlore.dev>
References: <175919@nixpkgs.nixlore.dev> <175919.rc888847634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175919#discussion_r888850669
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/healthchecks.nix b/nixos/modules/services/web-apps/healthchecks.nix
> @@ -0,0 +1,216 @@
> [...]
> +      DATABASES = {
> +          "default": {
> +          "ENGINE": "django.db.backends.sqlite3",
> +          "NAME": "${cfg.dataDir}/healthchecks.sqlite",
> +        }
> +      }
> +      with open("${cfg.secretKeyFile}", "r") as file:
> +          SECRET_KEY = file.readline()

Yes, that's a standard django "feature". The line in question was copied from netbox https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/netbox.nix#L33
