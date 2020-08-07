From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: add test for firejail
Date: Fri, 07 Aug 2020 18:47:32 +0000
Message-ID: <94878.rc467211265@nixpkgs.nixlore.dev>
In-Reply-To: <94878.patch.15c53cf0fa87@nixpkgs.nixlore.dev>
References: <94878@nixpkgs.nixlore.dev> <94878.patch.15c53cf0fa87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94878#discussion_r467211265
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/firejail.nix b/nixos/tests/firejail.nix
> @@ -0,0 +1,67 @@
> [...]
> +        mkdir my-secrets && echo s3cret > my-secrets/secret
> +
> +        echo publ1c > public
> +
> +        mkdir -p .config/firejail
> +        echo 'blacklist ''${HOME}/my-secrets' > .config/firejail/globals.local
> +      '';
> +    };

some whitespace to group the attributes would be very nice

```suggestion
    imports = [ ./common/user-account.nix ];
    
    programs.firejail = {
      enable = true;
      wrappedBinaries = {
        bash-jailed  = "${pkgs.bash}/bin/bash";
      };
    };
    
    systemd.services.setupFirejailTest = {
      wantedBy = [ "multi-user.target" ];
      before = [ "multi-user.target" ];
      environment = {
        HOME = "/home/alice";
      };
      
      unitConfig = {
        type = "oneshot";
        RemainAfterExit = true;
        user = "alice";
      };
      
      script = ''
        cd $HOME

        mkdir .password-store && echo s3cret > .password-store/secret
        mkdir my-secrets && echo s3cret > my-secrets/secret

        echo publ1c > public

        mkdir -p .config/firejail
        echo 'blacklist ''${HOME}/my-secrets' > .config/firejail/globals.local
      '';
    };
```
