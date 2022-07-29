From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/logiops: init
Date: Fri, 29 Jul 2022 01:05:25 +0000
Message-ID: <167388.rc932786294@nixpkgs.nixlore.dev>
In-Reply-To: <167388.patch.35fd7b08ab84@nixpkgs.nixlore.dev>
References: <167388@nixpkgs.nixlore.dev> <167388.patch.35fd7b08ab84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167388#discussion_r932786294
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/logiops/default.nix b/nixos/modules/hardware/logiops/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +      default = pkgs.logiops;
> +      defaultText = literalExpression "pkgs.logiops";
> +      description = "The package to use for logiops";
> +    };
> +
> +    settings = mkOption {
> +      inherit (pkgs.formats.libconfig { }) type;
> +      default = { };

Perhaps add an example to further help people get the nix syntax correct? Here's the arch "minimal" config translated.
```nix
    example = {
      devices = [{
        name =  "Wireless Mouse MX Master 3";

        smartshift = { 
          on = true; 
          threshold = 20;
        };

        hiresscroll = { 
          hires = true; 
          invert = false; 
          target = false; 
        };

        dpi = 1500;

        buttons = [
          { 
            cid = "0x53"; 
            action = { 
              type = "Keypress"; 
              keys = ["KEY_FORWARD"]; 
            }; 
          }
          { 
            cid = "0x56"; 
            action = { 
              type = "Keypress"; 
              keys = ["KEY_BACK"];    
            }; 
          }
        ];
      }];
    };  
```
