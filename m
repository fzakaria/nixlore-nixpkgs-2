From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] microbin: add service
Date: Sat, 14 Oct 2023 17:55:12 +0000
Message-ID: <251996.rc1359507674@nixpkgs.nixlore.dev>
In-Reply-To: <251996.patch.800933011244@nixpkgs.nixlore.dev>
References: <251996@nixpkgs.nixlore.dev> <251996.patch.800933011244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251996#discussion_r1359507674
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/microbin.nix b/nixos/modules/services/web-apps/microbin.nix
> @@ -0,0 +1,99 @@
> [...]
> +        ReadWritePaths = "${cfg.dataDir}";
> +        RestrictAddressFamilies = [ "AF_INET" "AF_INET6" ];
> +        RestrictNamespaces = true;
> +        RestrictRealtime = true;
> +        StateDirectory = "microbin";
> +        SystemCallArchitectures = [ "native" ];
> +        SystemCallFilter = [ "@system-service" ];
> +        WorkingDirectory = "${cfg.dataDir}";

```suggestion
        WorkingDirectory = cfg.dataDir;
```
