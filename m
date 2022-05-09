From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update public-inbox to 1.8.0 and add systemd services
Date: Mon, 09 May 2022 14:40:08 +0000
Message-ID: <104457.rc868090922@nixpkgs.nixlore.dev>
In-Reply-To: <104457.patch.fd2616c92c81@nixpkgs.nixlore.dev>
References: <104457@nixpkgs.nixlore.dev> <104457.patch.fd2616c92c81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104457#discussion_r868090922
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/public-inbox/default.nix b/pkgs/servers/mail/public-inbox/default.nix
> @@ -22,53 +77,85 @@ in
> [...]
> +
>    meta = with lib; {
>      homepage = "https://public-inbox.org/";
>      license = licenses.agpl3Plus;
> -    maintainers = with maintainers; [ qyliss ];
> -    platforms = platforms.all;
> +    maintainers = with maintainers; [ julm qyliss ];
> +    platforms = platforms.linux; # some tests fail on Darwin

It would probably be better to disable tests for darwin.
