From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Sat, 21 Aug 2021 08:05:00 +0000
Message-ID: <119132.rc693322673@nixpkgs.nixlore.dev>
In-Reply-To: <119132.rc693167438@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev> <119132.rc693167438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#discussion_r693322673
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mobilizon.nix b/nixos/modules/services/web-apps/mobilizon.nix
> @@ -0,0 +1,358 @@
> [...]
> +        --set-default RELEASE_TMP "/tmp"
> +
> +      makeWrapper \
> +        $src/bin/mobilizon_ctl \
> +        $out/bin/mobilizon_ctl \
> +        --run '. ${secretEnvFile}' \
> +        --set MOBILIZON_CONFIG_PATH "${configFile}" \
> +        --set-default RELEASE_TMP "/tmp"

~~The `mobilizon` script can be used both in the systemd unit and in user space by the admin, I personally think it's best if the `RELEASE_TMP` variable refers to the same directory in both cases. Although now that I look at the script in more detail, it might be a good thing to use `/tmp/mobilizon` or similar instead, to avoid collisions in case multiple Erlang/Elixir services are running.~~

But wait, `PrivateTmp` is already set for the Mobilizon service. It seems `RELEASE_TMP` is used only for `mobilizon eval`, `mobilizon daemon` and `mobilizon daemon_iex` which are all for when the service is not running, so it should be all good.
