From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security/sgx: init
Date: Tue, 03 Aug 2021 22:43:35 +0000
Message-ID: <129432.rc682149781@nixpkgs.nixlore.dev>
In-Reply-To: <129432.patch.319c9ae5821f@nixpkgs.nixlore.dev>
References: <129432@nixpkgs.nixlore.dev> <129432.patch.319c9ae5821f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129432#discussion_r682149781
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/sgx.nix b/nixos/modules/security/sgx.nix
> @@ -0,0 +1,167 @@
> [...]
> +          AESM_PATH = "/var/opt/aesmd";
> +          LD_LIBRARY_PATH = "${cfg.packages.psw}/lib:${path}";
> +        };
> +
> +        serviceConfig = {
> +          ExecStart = "${path}/aesm_service --no-daemon";
> +          ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
> +          ExecStartPre = [ "${pkgs.coreutils}/bin/mkdir -p /var/opt/aesmd/data /var/opt/aesmd/fwdir/data" ];

You could also leverage systemd sandboxing using `StateDirectory` and `BindPaths` to avoid the system-wide FHS path and tmpfiles.
