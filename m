From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/google-compute-config: fix module
Date: Mon, 10 Jan 2022 19:44:10 +0000
Message-ID: <144761.rc781497482@nixpkgs.nixlore.dev>
In-Reply-To: <144761.patch.69e4bae195d1@nixpkgs.nixlore.dev>
References: <144761@nixpkgs.nixlore.dev> <144761.patch.69e4bae195d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144761#discussion_r781497482
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/google-compute-config.nix b/nixos/modules/virtualisation/google-compute-config.nix
> @@ -2,13 +2,55 @@
> [...]
>      ../profiles/headless.nix
>      ../profiles/qemu-guest.nix
>    ];
>  
> +  environment.etc."sysctl.d/11-gce-network-security.conf".source = "${gce}/sysctl.d/11-gce-network-security.conf";
> +
> +  environment.etc."default/instance_configs.cfg".text = ''
> +    [Accounts]

@NinjaTrappeur can you compare your configuration here to the one from my PR and tell which other options are a good idea to use? Or to paraphase: which parts of default configuration did you change?
