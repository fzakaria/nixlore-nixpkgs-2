From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network: add gre virtual interfaces
Date: Sun, 05 Dec 2021 08:23:46 +0000
Message-ID: <148637.rc762527306@nixpkgs.nixlore.dev>
In-Reply-To: <148637.rc762470094@nixpkgs.nixlore.dev>
References: <148637@nixpkgs.nixlore.dev> <148637.rc762470094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148637#discussion_r762527306
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -1215,6 +1230,12 @@ in
>          message = ''
>            Setting a MAC Address for tun device ${i.name} isn't supported.
>          '';
> +      })) ++ (forEach interfaces (i: {
> +        assertion = (i.virtual && (i.virtualType == "gretun" ||
> +                                   i.virtualType == "gretap")) -> i.gre.remote != null;

Agreed.  Changed `gre.remote` to be `nullOr str`.
