From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webcord-vencord: override electron to use electron_24
Date: Sat, 23 Sep 2023 07:11:09 +0000
Message-ID: <255802.rc1334935070@nixpkgs.nixlore.dev>
In-Reply-To: <255802.rc1334366410@nixpkgs.nixlore.dev>
References: <255802@nixpkgs.nixlore.dev> <255802.rc1334366410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255802#discussion_r1334935070
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/default.nix b/pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/default.nix
> @@ -2,9 +2,12 @@
>  , substituteAll
>  , lib
>  , vencord-web-extension
> +, electron_24

Why don't we do something like what java is doing with jre? Let the package accept `electron` and set `electron = electron_xx;` in callPackage in `top-level/all-packages.nix`.

For webcord-vencord, we could do `callPackage ... { webcord = webcord.override { electron = electron_xx; }; }`
