From: "RealityAnomaly" <RealityAnomaly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security/sgx: init
Date: Wed, 07 Jul 2021 23:36:45 +0000
Message-ID: <129432.rc665771602@nixpkgs.nixlore.dev>
In-Reply-To: <129432.rc665687379@nixpkgs.nixlore.dev>
References: <129432@nixpkgs.nixlore.dev> <129432.rc665687379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129432#discussion_r665771602
X-GitHub-Login: RealityAnomaly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/sgx.nix b/nixos/modules/security/sgx.nix
> @@ -0,0 +1,167 @@
> [...]
> +          ProtectHome = true;
> +          ProtectKernelLogs = true;
> +          ProtectKernelModules = true;
> +          ProtectKernelTunables = true;
> +          ProtectHostname = true;
> +          ProtectProc = "invisible";
> +          ProtectSystem = "strict";
> +          RestrictAddressFamilies = [ "AF_UNIX" ];

I don't believe so, no. See https://github.com/intel/linux-sgx/blob/master/psw/ae/aesm_service/source/core/UnixServerSocket.cpp, it only has a provision for a unix socket.
