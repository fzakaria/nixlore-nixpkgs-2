From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] plausible: init at 1.3.0
Date: Wed, 02 Jun 2021 01:45:05 +0000
Message-ID: <124055.rc643593555@nixpkgs.nixlore.dev>
In-Reply-To: <124055.patch.204d1b693fa7@nixpkgs.nixlore.dev>
References: <124055@nixpkgs.nixlore.dev> <124055.patch.204d1b693fa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124055#discussion_r643593555
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/plausible/default.nix b/pkgs/servers/web-apps/plausible/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +
> +    # Ensure that `tzdata` doesn't write into its store-path
> +    # https://github.com/plausible/analytics/pull/1096, but rebased onto 1.3.0
> +    ./tzdata-rebased.patch
> +
> +    # CREATE EXTENSION requires super-user privileges. To avoid that, we just skip
> +    # the responsible SQL statement here and take care of it in the module.
> +    ./skip-create-ext.patch

I'm not sure you need this patch. If you create the extension before hand, it won't try to create it again.
