From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/doas: add options for sudo shim
Date: Fri, 14 Jul 2023 22:43:51 +0000
Message-ID: <228387.rc1264224626@nixpkgs.nixlore.dev>
In-Reply-To: <228387.patch.eb2b42aea55f@nixpkgs.nixlore.dev>
References: <228387@nixpkgs.nixlore.dev> <228387.patch.eb2b42aea55f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228387#discussion_r1264224626
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/doas-sudo-shim.nix b/nixos/tests/doas-sudo-shim.nix
> @@ -0,0 +1,32 @@
> [...]
> +        security.sudo.enable = false;
> +
> +        security.doas = {
> +          enable = true;
> +          sudoShim.enable = true;
> +          wheelNeedsPassword = false;
> +        };
> +      };

```suggestion
    nodes.machine = {
      users.users = {
        test0 = { isNormalUser = true; extraGroups = [ "wheel" ]; };
        test1 = { isNormalUser = true; };
      };

      security.sudo.enable = false;

      security.doas = {
        enable = true;
        sudoShim.enable = true;
        wheelNeedsPassword = false;
      };
    };
```
