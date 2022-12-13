From: "kaldonir" <kaldonir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pam: Allow backing the MOTD with a file
Date: Tue, 13 Dec 2022 14:27:19 +0000
Message-ID: <200720.rc1047224315@nixpkgs.nixlore.dev>
In-Reply-To: <200720.rc1037126396@nixpkgs.nixlore.dev>
References: <200720@nixpkgs.nixlore.dev> <200720.rc1037126396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200720#discussion_r1047224315
X-GitHub-Login: kaldonir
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

Thanks for the review! Good suggestion, I've swapped the branches.
