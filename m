From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] initrd-ssh: allow empty hostKeys
Date: Sat, 03 Dec 2022 14:07:10 +0000
Message-ID: <197382.rc1038781644@nixpkgs.nixlore.dev>
In-Reply-To: <197382.patch.3c1906b2023a@nixpkgs.nixlore.dev>
References: <197382@nixpkgs.nixlore.dev> <197382.patch.3c1906b2023a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197382#discussion_r1038781644
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/initrd-ssh.nix b/nixos/modules/system/boot/initrd-ssh.nix
> @@ -141,7 +150,7 @@ in
>        }
>  
>        {
> -        assertion = cfg.hostKeys != [];
> +        assertion = (cfg.hostKeys != []) || cfg.ignoreEmptryHostKeys;

`Empty` rather than `Emptry`
