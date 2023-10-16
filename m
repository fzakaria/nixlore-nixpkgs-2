From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adaptivemm: init at unstable-20230116
Date: Mon, 16 Oct 2023 23:15:51 +0000
Message-ID: <225782.rc1361350142@nixpkgs.nixlore.dev>
In-Reply-To: <225782.patch.6c3d98dd0e1e@nixpkgs.nixlore.dev>
References: <225782@nixpkgs.nixlore.dev> <225782.patch.6c3d98dd0e1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225782#discussion_r1361350142
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/adaptivemm.nix b/nixos/modules/services/misc/adaptivemm.nix
> @@ -0,0 +1,86 @@
> [...]
> +        EnvironmentFile = "/etc/sysconfig/adaptivemmd";
> +        ExecStart = let
> +          verboseFlag = assert (cfg.verbosity >= 0 && cfg.verbosity <= 5);
> +            if cfg.verbosity == 0 then ""
> +            else lib.concatStrings (["-"] ++ (lib.replicate cfg.verbosity "v"));
> +          aggressivenessFlag = assert (cfg.aggressiveness >= 1 && cfg.aggressiveness <= 3);
> +            "-a ${builtins.toString cfg.aggressiveness}";
> +          gapFlag = "-m ${builtins.toString cfg.maxWatermarkGap}";

```suggestion
          verboseFlag = if cfg.verbosity == 0 then ""
            else "-${lib.concatStrings (lib.replicate cfg.verbosity "v")}";
          aggressivenessFlag = "-a ${toString cfg.aggressiveness}";
          gapFlag = "-m ${toString cfg.maxWatermarkGap}";
```
