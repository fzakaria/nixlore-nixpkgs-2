From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Thu, 15 Dec 2022 01:14:22 +0000
Message-ID: <192285.rc1049120281@nixpkgs.nixlore.dev>
In-Reply-To: <192285.rc1049102836@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.rc1049102836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r1049120281
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/akkoma.nix b/nixos/modules/services/web-apps/akkoma.nix
> @@ -0,0 +1,1029 @@
> [...]
> +                  type = types.nonEmptyStr;
> +                  description = mdDoc "Instance description.";
> +                };
> +
> +                static_dir = mkOption {
> +                  type = absolutePath;
> +                  visible = false;
> +                  default = "${cfg.stateDir}/static";

The management command can write to this dir. It can be asked to [fetch custom emoji packs](https://docs.akkoma.dev/stable/administration/CLI_tasks/emoji/), in which case it saves them in there. It can also be asked to [fetch frontends](https://docs.akkoma.dev/stable/administration/CLI_tasks/robots_txt/), but since we're doing that via Nix in this module, imperative management is not going to work. 

We could expect users to manage emoji packs via Nix as well, but defaulting to a stateful dir allows for imperative management if people want it. 

As far as I'm aware, Akkoma proper does not write to this dir at runtime.
