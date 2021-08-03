From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security/sgx: init
Date: Tue, 03 Aug 2021 22:53:04 +0000
Message-ID: <129432.rc682153513@nixpkgs.nixlore.dev>
In-Reply-To: <129432.patch.319c9ae5821f@nixpkgs.nixlore.dev>
References: <129432@nixpkgs.nixlore.dev> <129432.patch.319c9ae5821f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129432#discussion_r682153513
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/sgx.nix b/nixos/modules/security/sgx.nix
> @@ -0,0 +1,167 @@
> [...]
> +          Group = "aesmd";
> +
> +          WorkingDirectory = "/var/opt/aesmd";
> +          RuntimeDirectory = "aesmd";
> +          RuntimeDirectoryMode = "0755";
> +          ReadWritePaths = [ "/var/opt/aesmd" ];
> +
> +          # Hardening

I really appreciate all the effort you've put into hardening. We should definitely have that but I wonder how tried and tested this configuration is as the upstream service definition does not declare any hardening. Do you run this service in production somewhere or can you share any other experiences?
