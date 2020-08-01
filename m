From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: change authorizedKeysFiles
Date: Sat, 01 Aug 2020 19:55:08 +0000
Message-ID: <94434.rc463994696@nixpkgs.nixlore.dev>
In-Reply-To: <94434.patch.61d334835c62@nixpkgs.nixlore.dev>
References: <94434@nixpkgs.nixlore.dev> <94434.patch.61d334835c62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94434#discussion_r463994696
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -232,9 +232,12 @@ in
>          '';
>        };
>  
> +      # These values are merged with the ones defined externally, see:
> +      # https://github.com/NixOS/nixpkgs/pull/10155
> +      # https://github.com/NixOS/nixpkgs/pull/41745

No they aren't! If those are option-defaults, those will be lost when defining `authorizedKeysFiles`.
