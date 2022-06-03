From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] healthchecks: init at 2.2.1
Date: Fri, 03 Jun 2022 11:05:03 +0000
Message-ID: <175919.rc888845119@nixpkgs.nixlore.dev>
In-Reply-To: <175919.patch.12d45dc3131d@nixpkgs.nixlore.dev>
References: <175919@nixpkgs.nixlore.dev> <175919.patch.12d45dc3131d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175919#discussion_r888845119
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/healthchecks.nix b/nixos/modules/services/web-apps/healthchecks.nix
> @@ -0,0 +1,216 @@
> [...]
> +        description = "Healthchecks WSGI Service";
> +        wantedBy = [ "healthchecks.target" ];
> +        after = [ "healthchecks-migration.service" ];
> +
> +        preStart = ''
> +          ${pkg}/bin/healthchecks collectstatic --no-input
> +          ${pkg}/bin/healthchecks remove_stale_contenttypes --no-input
> +          ${pkg}/bin/healthchecks compress

That should be done at compile time in the package to only run it once.
Doesn't this also write static files somewhere which would be lost?
