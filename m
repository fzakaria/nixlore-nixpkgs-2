From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sabnzbd: 3.4.0 -> 3.4.2, add missing dependencies, add a simple test
Date: Tue, 09 Nov 2021 14:49:18 +0000
Message-ID: <138800.rc745689834@nixpkgs.nixlore.dev>
In-Reply-To: <138800.patch.774c57e9af87@nixpkgs.nixlore.dev>
References: <138800@nixpkgs.nixlore.dev> <138800.patch.774c57e9af87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138800#discussion_r745689834
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/sabnzbd.nix b/nixos/tests/sabnzbd.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  machine = { pkgs, ... }: {
> +    services.sabnzbd = {
> +      enable = true;
> +    };
> +
> +    # unrar is unfree
> +    nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [ "unrar" ];

https://github.com/NixOS/nixpkgs/blob/1ffd57e92bdfed6936552b146d666604d0f3ba57/nixos/tests/nzbget.nix#L21
could the same thing be done here
