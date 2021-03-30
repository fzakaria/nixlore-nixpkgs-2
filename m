From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sane: added lp and avahi group
Date: Tue, 30 Mar 2021 14:24:17 +0000
Message-ID: <117952.rc604145420@nixpkgs.nixlore.dev>
In-Reply-To: <117952.rc603673869@nixpkgs.nixlore.dev>
References: <117952@nixpkgs.nixlore.dev> <117952.rc603673869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117952#discussion_r604145420
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/sane.nix b/nixos/modules/services/hardware/sane.nix
> @@ -153,6 +153,7 @@ in
>        users.users.scanner = {
>          uid = config.ids.uids.scanner;
>          group = "scanner";
> +        extraGroups = [ "lp" ] ++ (optionals config.services.avahi.enable [ "avahi" ]);

optional support all kinds of types and does weird things if you mix them. optionals is for lists only.
