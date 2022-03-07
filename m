From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/input-remapper: Fix missing [], add more options, add test
Date: Mon, 07 Mar 2022 16:40:37 +0000
Message-ID: <160777.rc820890786@nixpkgs.nixlore.dev>
In-Reply-To: <160777.rc810371084@nixpkgs.nixlore.dev>
References: <160777@nixpkgs.nixlore.dev> <160777.rc810371084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160777#discussion_r820890786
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

Added:

```
        # workaround for pkexec not working in the test environment
        # Error creating textual authentication agent:
        #   Error opening current controlling terminal for the process (`/dev/tty'):
        #   No such device or address
        # passwordless pkexec with polkit module also doesn't work
        # to allow the program to run, we replace pkexec with sudo
        # and turn on passwordless sudo
        # this is not correct in general but good enough for this test
```
