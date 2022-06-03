From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] healthchecks: init at 2.2.1
Date: Fri, 03 Jun 2022 12:33:33 +0000
Message-ID: <175919.rc888900944@nixpkgs.nixlore.dev>
In-Reply-To: <175919.rc888845119@nixpkgs.nixlore.dev>
References: <175919@nixpkgs.nixlore.dev> <175919.rc888845119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175919#discussion_r888900944
X-GitHub-Login: phaer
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

But its behavior depends on settings which could be modified via `extraConfig`, so i think packages build-time is the wrong place to run it?

It writes files to STATIC_ROOT which is set to /var/lib/healthchecks/static by default, so should be persistent on most systems.
