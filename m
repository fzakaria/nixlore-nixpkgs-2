From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos: add mysql/mariadb user authentication module
Date: Sun, 31 Jul 2022 10:35:14 +0000
Message-ID: <183717.rc933964505@nixpkgs.nixlore.dev>
In-Reply-To: <183717.patch.f23a1e6a54bb@nixpkgs.nixlore.dev>
References: <183717@nixpkgs.nixlore.dev> <183717.patch.f23a1e6a54bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183717#discussion_r933964505
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/nscd.nix b/nixos/modules/services/system/nscd.nix
> @@ -69,18 +92,23 @@ in
> [...]
> -        # from dropping privileges early. See ExecStart in systemd.service(5).
> +        # In some configurations, nscd needs to be started as root; it will
> +        # drop privileges after all the NSS modules have read their
> +        # configuration files. So prefix the ExecStart command with "!" to
> +        # prevent systemd from dropping privileges early. See ExecStart in
> +        # systemd.service(5). We use a static user, because some NSS modules
> +        # sill want to read their configuration files after the privilege drop
> +        # and so users can set the owner of those files to the nscd user.

Isn't it sufficient to work with `SupplementaryGroups` here ot make sure that whatever group owns the config files is also used by the service?

Anyways, cc @arianvp @flokli @mweinelt.
