From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ananicy: init at unstable-2021-11-05
Date: Wed, 10 Nov 2021 22:30:03 +0000
Message-ID: <144933.rc747036328@nixpkgs.nixlore.dev>
In-Reply-To: <144933.rc746085624@nixpkgs.nixlore.dev>
References: <144933@nixpkgs.nixlore.dev> <144933.rc746085624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144933#discussion_r747036328
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ananicy.nix b/nixos/modules/services/misc/ananicy.nix
> @@ -0,0 +1,107 @@
> [...]
> +        rule_load = mkOD true;
> +        apply_nice = mkOD true;
> +        apply_ioclass = mkOD true;
> +        apply_ionice = mkOD true;
> +        apply_sched = mkOD true;
> +        apply_oom_score_adj = mkOD true;
> +        apply_cgroup = mkOD true;
> +      } // (if (cfg.package == pkgs.ananicy-cpp) then {

changed it to `((lib.getName cfg.package) == (lib.getName pkgs.ananicy-cpp))`
