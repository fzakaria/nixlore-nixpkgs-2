From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] healthchecks: init at 2.2.1
Date: Fri, 03 Jun 2022 11:15:37 +0000
Message-ID: <175919.rc888850838@nixpkgs.nixlore.dev>
In-Reply-To: <175919.rc888847482@nixpkgs.nixlore.dev>
References: <175919@nixpkgs.nixlore.dev> <175919.rc888847482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175919#discussion_r888850838
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/healthchecks.nix b/nixos/modules/services/web-apps/healthchecks.nix
> @@ -0,0 +1,216 @@
> [...]
> +      # install requirements.txt and do manage.py runserver and it works
> +      DEFAULT_AUTO_FIELD = "django.db.models.AutoField"
> +      DATABASES = {
> +          "default": {
> +          "ENGINE": "django.db.backends.sqlite3",
> +          "NAME": "${cfg.dataDir}/healthchecks.sqlite",
> +        }
> +      }

Yes, anything in extraConfig will overwrite those default settings
