From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus: add `enableAgentMode` option
Date: Sat, 02 Dec 2023 16:22:49 +0000
Message-ID: <226923.rc1412834514@nixpkgs.nixlore.dev>
In-Reply-To: <226923.patch.5c6c35d0f807@nixpkgs.nixlore.dev>
References: <226923@nixpkgs.nixlore.dev> <226923.patch.5c6c35d0f807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226923#discussion_r1412834514
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
> @@ -41,12 +41,12 @@ let
> [...]
>      global = filterValidPrometheus cfg.globalConfig;
> -    rule_files = map (promtoolCheck "check rules" "rules") (cfg.ruleFiles ++ [
> -      (pkgs.writeText "prometheus.rules" (concatStringsSep "\n" cfg.rules))
> -    ]);
>      scrape_configs = filterValidPrometheus cfg.scrapeConfigs;
>      remote_write = filterValidPrometheus cfg.remoteWrite;
>      remote_read = filterValidPrometheus cfg.remoteRead;
> +    rule_files = optionals (cfg.enableAgentMode != true) (map (promtoolCheck "check rules" "rules") (cfg.ruleFiles ++ [

```suggestion
    rule_files = optionals (!(cfg.enableAgentMode)) (map (promtoolCheck "check rules" "rules") (cfg.ruleFiles ++ [
```

`X!=true` is the same as
`!X`.
