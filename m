From: "LudovicoPiero" <LudovicoPiero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webcord-vencord: override electron to use electron_24
Date: Sat, 23 Sep 2023 06:30:15 +0000
Message-ID: <255802.rc1334931149@nixpkgs.nixlore.dev>
In-Reply-To: <255802.rc1334366410@nixpkgs.nixlore.dev>
References: <255802@nixpkgs.nixlore.dev> <255802.rc1334366410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255802#discussion_r1334931149
X-GitHub-Login: LudovicoPiero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/default.nix b/pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/default.nix
> @@ -2,9 +2,12 @@
>  , substituteAll
>  , lib
>  , vencord-web-extension
> +, electron_24

Ugghh, Got this error using `pkgs.electron_24`
```console
       error: undefined variable 'pkgs'

       at /home/ludovico/Code/nixpkgs/pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/default.nix:5:14:

            4| , vencord-web-extension
            5| , electron ? pkgs.electron_24
             |              ^
            6| }:
```

I think it's just better to use the old 
```nix
electron_25 = electron_24
```
