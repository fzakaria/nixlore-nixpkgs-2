From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pam: enable unlocking ZFS home dataset
Date: Sat, 29 Apr 2023 18:27:53 +0000
Message-ID: <228956.rc1181112629@nixpkgs.nixlore.dev>
In-Reply-To: <228956.patch.87cbaf7ce339@nixpkgs.nixlore.dev>
References: <228956@nixpkgs.nixlore.dev> <228956.patch.87cbaf7ce339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228956#discussion_r1181112629
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -1202,6 +1222,34 @@ in
>        };
>      };
>  
> +    security.pam.zfs = {

There should be an assertion somewhere to detect if the user has indeed ZFS supported on the system, it does not make sense to have those modules loaded without ZFS support.
