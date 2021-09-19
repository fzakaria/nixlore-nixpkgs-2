From: "iagocq" <iagocq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adguardhome: add support for platforms other than x86_64-linux
Date: Sun, 19 Sep 2021 03:23:38 +0000
Message-ID: <124026.rc711675427@nixpkgs.nixlore.dev>
In-Reply-To: <124026.rc711651970@nixpkgs.nixlore.dev>
References: <124026@nixpkgs.nixlore.dev> <124026.rc711651970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124026#discussion_r711675427
X-GitHub-Login: iagocq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/adguardhome/default.nix b/pkgs/servers/adguardhome/default.nix
> @@ -1,23 +1,24 @@
> [...]
> +
>    meta = with lib; {
>      homepage = "https://github.com/AdguardTeam/AdGuardHome";
>      description = "Network-wide ads & trackers blocking DNS server";
> -    platforms = platforms.linux;
> -    maintainers = with maintainers; [ numkem ];
> -    license = licenses.gpl3;
> +    platforms = platforms.unix;

sadly there isn’t a binary package for aarch64-darwin in the latest release version. I changed `platforms` to only include the ones we download the bins for though
