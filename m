From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security/sgx: init
Date: Wed, 04 Aug 2021 04:27:57 +0000
Message-ID: <129432.rc682277219@nixpkgs.nixlore.dev>
In-Reply-To: <129432.rc682153513@nixpkgs.nixlore.dev>
References: <129432@nixpkgs.nixlore.dev> <129432.rc682153513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129432#discussion_r682277219
X-GitHub-Login: Mic92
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

From my own experience with running aesmd and systemd hardening option, the option chosen here looks fine.
It looks scary of the high number but to be honest most services should not do the majority of options that were disabled here. I also prefer remove hardening afterwards rather than breaking existing setups by adding more hardening later.
