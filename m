From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sane: added lp and avahi group
Date: Tue, 30 Mar 2021 11:23:46 +0000
Message-ID: <117952.rc604008718@nixpkgs.nixlore.dev>
In-Reply-To: <117952.rc603673869@nixpkgs.nixlore.dev>
References: <117952@nixpkgs.nixlore.dev> <117952.rc603673869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117952#discussion_r604008718
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/sane.nix b/nixos/modules/services/hardware/sane.nix
> @@ -153,6 +153,7 @@ in
>        users.users.scanner = {
>          uid = config.ids.uids.scanner;
>          group = "scanner";
> +        extraGroups = [ "lp" ] ++ (optionals config.services.avahi.enable [ "avahi" ]);

Hmm, nixpkgs is pretty diverse in use of optional/optionals on single item. I would probably prefer leaving it as it is, as @SuperSandro2000 suggests.
