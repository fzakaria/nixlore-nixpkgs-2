From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud: make home group-readable
Date: Wed, 10 Mar 2021 09:15:28 +0000
Message-ID: <115317.rc591252437@nixpkgs.nixlore.dev>
In-Reply-To: <115317.patch.0d0d796cd2f5@nixpkgs.nixlore.dev>
References: <115317@nixpkgs.nixlore.dev> <115317.patch.0d0d796cd2f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115317#discussion_r591252437
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -485,9 +485,8 @@ in {
>            wantedBy = [ "multi-user.target" ];
>            before = [ "phpfpm-nextcloud.service" ];
>            path = [ occ ];
> +          serviceConfig.ExecStartPre = "+${pkgs.coreutils}/bin/install -m750 --owner nextcloud --group nextcloud -d ${cfg.home}";

I guess this should be enough?

```suggestion
          serviceConfig.ExecStartPre = "+${pkgs.coreutils}/bin/install -m710 --owner nextcloud --group nextcloud -d ${cfg.home}";
```
