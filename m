From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manticore: init module
Date: Thu, 03 Nov 2022 17:03:51 +0000
Message-ID: <197193.rc1013185766@nixpkgs.nixlore.dev>
In-Reply-To: <197193.patch.cf52591a0a17@nixpkgs.nixlore.dev>
References: <197193@nixpkgs.nixlore.dev> <197193.patch.cf52591a0a17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197193#discussion_r1013185766
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/manticore.nix b/nixos/modules/services/search/manticore.nix
> @@ -0,0 +1,78 @@
> [...]
> +          KillMode = "process";
> +          KillSignal = "SIGTERM";
> +          SendSIGKILL = "no";
> +          LimitNOFILE = 65536;
> +          LimitCORE = "infinity";
> +          LimitMEMLOCK = "infinity";
> +          Restart = "on-failure";
> +          ExecStartPre="${pkgs.coreutils}/bin/mkdir -p /var/run/manticore";

```suggestion
```
Use tmpfiles.d
