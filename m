From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/input-remapper: Fix missing [], add more options, add test
Date: Mon, 07 Mar 2022 13:26:08 +0000
Message-ID: <160777.rc820700339@nixpkgs.nixlore.dev>
In-Reply-To: <160777.rc810371084@nixpkgs.nixlore.dev>
References: <160777@nixpkgs.nixlore.dev> <160777.rc810371084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160777#discussion_r820700339
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/input-remapper.nix b/nixos/tests/input-remapper.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +        services.xserver.enable = true;
> +        services.input-remapper.enable = true;
> +        users.users.sybil = { isNormalUser = true; group = "wheel"; };
> +        test-support.displayManager.auto.user = user.name;
> +        # passwordless pkexec bodge
> +        security.sudo = { enable = true; wheelNeedsPassword = false; };
> +        security.wrappers.pkexec = pkgs.lib.mkForce

Unfortunately I don't know a better way to fix this. Could you maybe add a comment that explains the situation?
