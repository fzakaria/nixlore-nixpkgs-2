From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adguardhome: add support for platforms other than x86_64-linux
Date: Sat, 18 Sep 2021 22:59:14 +0000
Message-ID: <124026.rc711651970@nixpkgs.nixlore.dev>
In-Reply-To: <124026.patch.12c6592208ce@nixpkgs.nixlore.dev>
References: <124026@nixpkgs.nixlore.dev> <124026.patch.12c6592208ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124026#discussion_r711651970
X-GitHub-Login: Artturin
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

```suggestion
    platforms = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" "i686-linux" ];
```
