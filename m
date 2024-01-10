From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pretalx: init at 2.3.2
Date: Wed, 10 Jan 2024 23:21:37 +0000
Message-ID: <231684.rc1448100426@nixpkgs.nixlore.dev>
In-Reply-To: <231684.patch.eebf10f83d2c@nixpkgs.nixlore.dev>
References: <231684@nixpkgs.nixlore.dev> <231684.patch.eebf10f83d2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231684#discussion_r1448100426
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pretalx.nix b/nixos/modules/services/web-apps/pretalx.nix
> @@ -0,0 +1,406 @@
> [...]
> +
> +          if [[ $version != ${cfg.package.version} ]]; then
> +            ${cfg.package.python.interpreter} -m pretalx migrate
> +
> +            echo "${cfg.package.version}" > "$versionFile"
> +          fi
> +
> +          echo "Run 'pretalx-manage init' to initialize your instance! Then log in at ${cfg.settings.site.url}/orga/."

This will only be displayed in the logs. We should copy https://github.com/ngi-nix/ngipkgs/blob/7c20b94946a653a8f2a9f483c289f4733978e4b2/modules/pretalx.nix#L518-L534 to make this easier for end users.
