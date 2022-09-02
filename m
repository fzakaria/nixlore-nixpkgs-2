From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/wordpress: Fix loosing theme and plugin settings on update
Date: Fri, 02 Sep 2022 14:01:53 +0000
Message-ID: <188863.rc961717904@nixpkgs.nixlore.dev>
In-Reply-To: <188863.patch.58a4f0b116a9@nixpkgs.nixlore.dev>
References: <188863@nixpkgs.nixlore.dev> <188863.patch.58a4f0b116a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188863#discussion_r961717904
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -148,6 +148,24 @@ Available as [services.patroni](options.html#opt-services.patroni.enable).
> [...]
> +  sudo -u wordpress wp maintenance-mode status
> +  sudo -u wordpress wp db export
> +  sudo -u wordpress wp db search name-version
> +  sudo -u wordpress wp search-replace --dry-run --verbose --precise name-version name
> +  # repeat without --dry-run if satisfied with results
> +  sudo -u wordpress wp maintenance-mode deactivate
> +  ```
> +  (https://developer.wordpress.org/cli/commands/). Afterwards verify that the website is working fine and no settings got lost. If case of loss you can recover using the exported sql dump.

```suggestion
  (https://developer.wordpress.org/cli/commands/). Afterwards verify that the website is working fine and no settings got lost. In case of loss you can recover using the exported sql dump.
```

Add program listing to import.
