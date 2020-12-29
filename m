From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-smokeping-prober: init at 0.3.1 from git
Date: Tue, 29 Dec 2020 18:54:31 +0000
Message-ID: <107891.rc549812232@nixpkgs.nixlore.dev>
In-Reply-To: <107891.patch.2c329d795442@nixpkgs.nixlore.dev>
References: <107891@nixpkgs.nixlore.dev> <107891.patch.2c329d795442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107891#discussion_r549812232
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/smokeping-prober.nix b/pkgs/servers/monitoring/prometheus/smokeping-prober.nix
> @@ -0,0 +1,43 @@
> [...]
> +      Version = baseVersion;
> +      Revision = commit;
> +      Branch = commit;
> +      BuildUser = "nix";
> +    };
> +    varFlags = lib.concatStringsSep " " (lib.mapAttrsToList (name: value: "-X github.com/prometheus/common/version.${name}=${value}") setVars);
> +  in [
> +    "-ldflags=${varFlags}"

Please add -s -w to ldflags.
