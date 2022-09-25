From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kthxbye: init at 0.15
Date: Sun, 25 Sep 2022 13:19:18 +0000
Message-ID: <190496.rc979406225@nixpkgs.nixlore.dev>
In-Reply-To: <190496.patch.5a93846946dd@nixpkgs.nixlore.dev>
References: <190496@nixpkgs.nixlore.dev> <190496.patch.5a93846946dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190496#discussion_r979406225
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/kthxbye.nix b/nixos/modules/services/monitoring/kthxbye.nix
> @@ -0,0 +1,159 @@
> [...]
> +          -alertmanager.uri ${cfg.alertmanager.uri} \
> +          -extend-by ${cfg.extendBy} \
> +          -extend-if-expiring-in ${cfg.extendIfExpiringIn} \
> +          -extend-with-prefix ${cfg.extendWithPrefix} \
> +          -interval ${cfg.interval} \
> +          -listen ${cfg.listenAddress}:${toString cfg.port} \
> +          ${if cfg.logJSON then "-log-json" else ""} \
> +          ${if cfg.maxDuration != null then "-max-duration ${cfg.maxDuration}" else ""} \

Not important, same thing, but a little bit nicer in my opinion. If you like.

```suggestion
          ${optionalString cfg.logJSON "-log-json"} \
          ${optionalString (cfg.maxDuration != null) "-max-duration ${cfg.maxDuration}"} \
```
