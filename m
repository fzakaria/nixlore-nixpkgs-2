From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/input-remapper: Fix missing [], add more options, add test
Date: Fri, 18 Feb 2022 22:11:43 +0000
Message-ID: <160777.rc810371084@nixpkgs.nixlore.dev>
In-Reply-To: <160777.patch.064362042091@nixpkgs.nixlore.dev>
References: <160777@nixpkgs.nixlore.dev> <160777.patch.064362042091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160777#discussion_r810371084
X-GitHub-Login: LunNova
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

Hopefully someone knows a better way to do this?

I tried adding wheel to pkexec's admin group using the polkit module but pkexec was crashing due to something wrong with `/dev/tty`.
