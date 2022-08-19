From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rmfakecloud: expose serviceDataDir option
Date: Fri, 19 Aug 2022 13:21:00 +0000
Message-ID: <187339.rc950183435@nixpkgs.nixlore.dev>
In-Reply-To: <187339.patch.a0e59fbfbe03@nixpkgs.nixlore.dev>
References: <187339@nixpkgs.nixlore.dev> <187339.patch.a0e59fbfbe03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187339#discussion_r950183435
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/rmfakecloud.nix b/nixos/modules/services/misc/rmfakecloud.nix
> @@ -136,8 +143,8 @@ in {
>          RestrictRealtime = true;
>          RestrictSUIDSGID = true;
>          SystemCallArchitectures = "native";
> -        WorkingDirectory = serviceDataDir;
> -        StateDirectory = baseNameOf serviceDataDir;
> +        WorkingDirectory = cfg.serviceDataDir;
> +        StateDirectory = baseNameOf cfg.serviceDataDir;

This doesn't work when a path outside of `/var/lib/` is specified.
```suggestion
        StateDirectory = mkIf (cfg.serviceDataDir == "/var/lib/rmfakecloud) "rmfakecloud";`
```
