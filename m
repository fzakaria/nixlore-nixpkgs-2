From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] plausible: init at 1.3.0
Date: Mon, 12 Jul 2021 21:32:47 +0000
Message-ID: <124055.rc668271575@nixpkgs.nixlore.dev>
In-Reply-To: <124055.patch.885512d693d4@nixpkgs.nixlore.dev>
References: <124055@nixpkgs.nixlore.dev> <124055.patch.885512d693d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124055#discussion_r668271575
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/plausible.nix b/nixos/modules/services/web-apps/plausible.nix
> @@ -0,0 +1,273 @@
> [...]
> +with lib;
> +
> +let
> +  cfg = config.services.plausible;
> +
> +  # FIXME consider using LoadCredential as soon as it actually works.
> +  envSecrets = ''
> +    export ADMIN_USER_PWD="$(<${cfg.adminUser.passwordFile})"

As pretty much 100% of shell scripts, this is probably wrong:

The shell this runs in doesn't have `set -e` nor any other reasonable way of error propagation, so when the configured file isn't readable by the `DynamicUser`, this code just prints e.g.

```
/nix/store/rwfwdk34fyz9qqyvn4vs0lnswscd73x0-plausible-setup: line 2: /var/lib/plausible/plausible-admin-user-password-file: Permission denied
/nix/store/rwfwdk34fyz9qqyvn4vs0lnswscd73x0-plausible-setup: line 3: /var/lib/plausible/plausible-secret-keybase-file: Permission denied
```

and then happily goes on with its day, with `ADMIN_USER_PWD` and `SECRET_KEY_BASE` set to the empty string.
