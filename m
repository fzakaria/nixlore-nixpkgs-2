From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/wordpress: Fix loosing theme and plugin settings on update
Date: Fri, 02 Sep 2022 14:02:29 +0000
Message-ID: <188863.rc961718608@nixpkgs.nixlore.dev>
In-Reply-To: <188863.patch.58a4f0b116a9@nixpkgs.nixlore.dev>
References: <188863@nixpkgs.nixlore.dev> <188863.patch.58a4f0b116a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188863#discussion_r961718608
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -148,6 +148,24 @@ Available as [services.patroni](options.html#opt-services.patroni.enable).
> [...]
> +  sudo -u wordpress wp search-replace --dry-run --verbose --precise name-version name
> +  # repeat without --dry-run if satisfied with results
> +  sudo -u wordpress wp maintenance-mode deactivate
> +  ```
> +  (https://developer.wordpress.org/cli/commands/). Afterwards verify that the website is working fine and no settings got lost. If case of loss you can recover using the exported sql dump.
> +
> +- `services.wordpress.$name.database.name` default value has changed from `wordpress` to `wordpress-${name}`.
> +  This will break existing installations if you don't manually set `services.wordpress.$name.database.name` back to `wordpress` or rename the database manually to the new name.

Explain why this is a good thing. Also if the module supports mysql by default, add a hint on how to rename an existing database.
