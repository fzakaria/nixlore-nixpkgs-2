From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add cachix watch-store service
Date: Mon, 17 Oct 2022 13:25:18 +0000
Message-ID: <196417.rc997058695@nixpkgs.nixlore.dev>
In-Reply-To: <196417.patch.dc529302fecd@nixpkgs.nixlore.dev>
References: <196417@nixpkgs.nixlore.dev> <196417.patch.dc529302fecd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196417#discussion_r997058695
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/cachix-watch-store.nix b/nixos/modules/services/system/cachix-watch-store.nix
> @@ -0,0 +1,77 @@
> [...]
> +        KillMode = "process";
> +        Restart = "on-failure";
> +        DynamicUser = true;
> +        LoadCredential = [
> +          "config:${cfg.configFile}"
> +        ];
> +        ExecStart = ''
> +          ${cfg.package}/bin/cachix --config ''${CREDENTIALS_DIRECTORY}/config${lib.optionalString cfg.verbose " --verbose"}${lib.optionalString (cfg.host != null) " --host ${cfg.host}"} watch-store${lib.optionalString (cfg.compressionLevel != null) " --compression-level ${cfg.compressionLevel}"}${lib.optionalString (cfg.jobs != null) " --jobs ${toString cfg.jobs}"} ${cfg.cacheName}'';

```suggestion
        ExecStart =
          let command = [''${cfg.package}/bin/cachix" "--config" "'${CREDENTIALS_DIRECTORY}/config"] ++ (lib.optional cfg.verbose "--verbose") ++ (lib.optionals (cfg.host != null) ["--host" cfg.host]) ++ ["watch-store"] ++ (lib.optionals cfg.compressionLevel != null) ["--compression-level" (toString cfg.compressionLevel)]) ++ (lib.optionals (cfg.jobs != null) ["--jobs" (toString cfg.jobs)]) ++ [cfg.cacheName];
          in
            lib.escapeShellArgs command;
```
Something like this could be more readable?
