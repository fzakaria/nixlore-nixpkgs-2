From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-gc: add persistent and randomizeDelaySec options
Date: Wed, 30 Dec 2020 14:04:13 +0000
Message-ID: <107959.rc550205598@nixpkgs.nixlore.dev>
In-Reply-To: <107959.rc550182708@nixpkgs.nixlore.dev>
References: <107959@nixpkgs.nixlore.dev> <107959.rc550182708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107959#discussion_r550205598
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-gc.nix b/nixos/modules/services/misc/nix-gc.nix
> @@ -50,11 +82,18 @@ in
> [...]
>  
> -    systemd.services.nix-gc =
> -      { description = "Nix Garbage Collector";
> -        script = "exec ${config.nix.package.out}/bin/nix-collect-garbage ${cfg.options}";
> -        startAt = optional cfg.automatic cfg.dates;
> +    systemd.services.nix-gc = {
> +      description = "Nix Garbage Collector";
> +      script = "exec ${config.nix.package.out}/bin/nix-collect-garbage ${cfg.options}";

Respectfully disagree with the suggestion. This has been done in 2013 and decided against in 65277727e89ef7cd8657eca1c0fda4c2892d3fea.

Additional arguments:
- *don't fix it if it ain't broken*
- unity of subject-matter: this PR is about the timer, not about tweaking the `ExecStart` value. This should be PRd and argued separately.
