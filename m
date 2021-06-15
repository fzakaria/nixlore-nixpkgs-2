From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init vikunja package and module
Date: Tue, 15 Jun 2021 00:20:46 +0000
Message-ID: <126531.rc651360528@nixpkgs.nixlore.dev>
In-Reply-To: <126531.patch.08ea63831aba@nixpkgs.nixlore.dev>
References: <126531@nixpkgs.nixlore.dev> <126531.patch.08ea63831aba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126531#discussion_r651360528
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/vikunja.nix b/nixos/modules/services/web-apps/vikunja.nix
> @@ -0,0 +1,235 @@
> [...]
> +        service.frontendurl = "${cfg.frontendScheme}://${cfg.frontendHostname}";
> +        }
> +   ));
> +  useMysql = cfg.config.database.type == "mysql";
> +  usePostgresql = cfg.config.database.type == "postgres";
> +in {
> +  options.services.vikunja = with lib; {
> +    enable = mkEnableOption "Enable Vikunja service";

The "Enable" text is redundant. You want:
```suggestion
    enable = mkEnableOption "Vikunja service";
```

See [this](https://github.com/NixOS/nixpkgs/blob/8010a87811158ab375e1d4209bd248a70822318b/lib/options.nix#L85-L99) to understand why.
