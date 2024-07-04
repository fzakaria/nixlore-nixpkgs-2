From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Kdenlive/mlt: enable glaxnimate to add vectorial animations
Date: Thu, 04 Jul 2024 07:43:56 +0000
Message-ID: <209941.c2208324341@nixpkgs.nixlore.dev>
In-Reply-To: <209941@nixpkgs.nixlore.dev>
References: <209941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209941#issuecomment-2208324341
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used the version you mentioned, and tested it by creating a nixos test VM with this config:

```nix
{
    imports = [
      ./common/x11.nix
    ];

    services.xserver.enable = true;
    environment.systemPackages = with pkgs; [
      kdePackages.kdenlive
    ];
  }
```
So the home directory is always pristine.

Running the configuration wizard shows no error message, so something is working :sweat_smile: still, "Create animation" is greyed out:

![image](https://github.com/NixOS/nixpkgs/assets/303489/e5ed6064-bccc-4d67-a00d-7e55dee5af92)
