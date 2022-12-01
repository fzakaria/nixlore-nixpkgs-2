From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pam: Allow backing the MOTD with a file
Date: Thu, 01 Dec 2022 13:45:35 +0000
Message-ID: <200720.rc1037126396@nixpkgs.nixlore.dev>
In-Reply-To: <200720.patch.192ae663cc6b@nixpkgs.nixlore.dev>
References: <200720@nixpkgs.nixlore.dev> <200720.patch.192ae663cc6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200720#discussion_r1037126396
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -760,7 +760,9 @@ let
>      };
>    }));
>  
> -  motd = pkgs.writeText "motd" config.users.motd;
> +  motd = if !(isNull config.users.motdFile)

Could we reverse the if branches and negate the if condition so it's easier to read?
