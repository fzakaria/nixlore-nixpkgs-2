From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security/sgx: init
Date: Wed, 07 Jul 2021 20:31:49 +0000
Message-ID: <129432.rc665686845@nixpkgs.nixlore.dev>
In-Reply-To: <129432.patch.319c9ae5821f@nixpkgs.nixlore.dev>
References: <129432@nixpkgs.nixlore.dev> <129432.patch.319c9ae5821f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129432#discussion_r665686845
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/sgx.nix b/nixos/modules/security/sgx.nix
> @@ -0,0 +1,167 @@
> [...]
> +          # environment
> +          User = "aesmd";
> +          Group = "aesmd";
> +
> +          WorkingDirectory = "/var/opt/aesmd";
> +          RuntimeDirectory = "aesmd";
> +          RuntimeDirectoryMode = "0755";
> +          ReadWritePaths = [ "/var/opt/aesmd" ];

Some simple nixos tests that checks if the aesmd service starts and accepts connections on its unix sockets, would be nice.
