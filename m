From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/photoprism: init module
Date: Sun, 08 Jan 2023 17:23:41 +0000
Message-ID: <207567.rc1064176479@nixpkgs.nixlore.dev>
In-Reply-To: <207567.rc1059801111@nixpkgs.nixlore.dev>
References: <207567@nixpkgs.nixlore.dev> <207567.rc1059801111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207567#discussion_r1064176479
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/photoprism.nix b/nixos/modules/services/web-apps/photoprism.nix
> @@ -0,0 +1,139 @@
> [...]
> +      '';
> +
> +      # reminder: easier password configuration: https://github.com/photoprism/photoprism/pull/2302
> +      script = ''
> +        ${lib.optionalString (cfg.passwordFile != null) ''
> +          export PHOTOPRISM_ADMIN_PASSWORD=$(cat "$CREDENTIALS_DIRECTORY/PHOTOPRISM_ADMIN_PASSWORD")
> +        ''}
> +        ${cfg.package}/bin/photoprism migrations run -f

the problem here is when photoprism is started the first time.
The admin account gets created when the first photoprism command is executed. So when executing the migration this already takes place.
So this will only be fixed with
```
      preStart = ''
        ln -sf ${manage} photoprism-manage

        ${lib.optionalString (cfg.passwordFile != null) ''
          export PHOTOPRISM_ADMIN_PASSWORD=$(cat "$CREDENTIALS_DIRECTORY/PHOTOPRISM_ADMIN_PASSWORD")
        ''}
        exec ${cfg.package}/bin/photoprism migrations run -f
      '';

      script = ''
        ${lib.optionalString (cfg.passwordFile != null) ''
          export PHOTOPRISM_ADMIN_PASSWORD=$(cat "$CREDENTIALS_DIRECTORY/PHOTOPRISM_ADMIN_PASSWORD")
        ''}
        exec ${cfg.package}/bin/photoprism start
      '';
```
What do you think about this?
Maybe its nice to have it correct in the first place and if the fixes arrive simple removals make everything nice. Otherwise we might forget about it.
