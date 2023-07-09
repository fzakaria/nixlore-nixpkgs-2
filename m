From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Sun, 09 Jul 2023 15:15:54 +0000
Message-ID: <224881.rc1257500038@nixpkgs.nixlore.dev>
In-Reply-To: <224881@nixpkgs.nixlore.dev>
References: <224881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224881#discussion_r1257500038
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pihole-adminlte/default.nix b/pkgs/servers/pihole-adminlte/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    substituteInPlace settings.php \
> +      --replace '/usr/bin/pihole-FTL' ${pihole-ftl}/bin/pihole-FTL
> +
> +    substituteInPlace scripts/pi-hole/php/func.php \
> +      --replace 'pidof pihole-FTL' '${procps}/bin/pidof pihole-FTL' \
> +      --replace "ps -p" "${procps}/bin/ps -p"
> +
> +    substituteInPlace scripts/pi-hole/php/func.php \

```suggestion
      --replace "ps -p" "${procps}/bin/ps -p" \
```
