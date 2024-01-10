From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pretalx: init at 2.3.2
Date: Wed, 10 Jan 2024 21:41:08 +0000
Message-ID: <231684.rc1448011144@nixpkgs.nixlore.dev>
In-Reply-To: <231684.patch.eebf10f83d2c@nixpkgs.nixlore.dev>
References: <231684@nixpkgs.nixlore.dev> <231684.patch.eebf10f83d2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231684#discussion_r1448011144
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pretalx.nix b/nixos/modules/services/web-apps/pretalx.nix
> @@ -0,0 +1,406 @@
> [...]
> +    systemd.services = let
> +      commonUnitConfig = {
> +        environment = {
> +          inherit PYTHONPATH;
> +          PRETALX_CONFIG_FILE = format.generate "pretalx.cfg" cfg.settings;
> +        };
> +        serviceConfig = {
> +          DynamicUser = true;

We shouldn't use a dynamic user since we could potentially write lots of files to disk which works not great with it and pretalx-manage should work even if pretalx is stopped.

We can copy that from https://github.com/ngi-nix/ngipkgs/blob/7c20b94946a653a8f2a9f483c289f4733978e4b2/modules/pretalx.nix#L423-L430
