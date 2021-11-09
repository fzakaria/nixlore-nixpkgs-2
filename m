From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ananicy: init at unstable-2021-11-05
Date: Tue, 09 Nov 2021 22:11:05 +0000
Message-ID: <144933.rc746085624@nixpkgs.nixlore.dev>
In-Reply-To: <144933.patch.8743e81cd309@nixpkgs.nixlore.dev>
References: <144933@nixpkgs.nixlore.dev> <144933.patch.8743e81cd309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144933#discussion_r746085624
X-GitHub-Login: thiagokokada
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

I don't think this is a good idea. If I for example use `pkgs.unstable.ananicy-cpp`, I can possibly run with different versions of `ananicy` and this will apply the rules from `ananicy`.
