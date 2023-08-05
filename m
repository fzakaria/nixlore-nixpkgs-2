From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update dnsmasq.nix
Date: Sat, 05 Aug 2023 21:06:40 +0000
Message-ID: <229038.rc1285123227@nixpkgs.nixlore.dev>
In-Reply-To: <229038.patch.5e8c079ec4b2@nixpkgs.nixlore.dev>
References: <229038@nixpkgs.nixlore.dev> <229038.patch.5e8c079ec4b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229038#discussion_r1285123227
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnsmasq.nix b/nixos/modules/services/networking/dnsmasq.nix
> @@ -112,7 +112,7 @@ in
>            touch ${stateDir}/dnsmasq.leases
>            chown -R dnsmasq ${stateDir}
>            touch /etc/dnsmasq-{conf,resolv}.conf
> -          dnsmasq --test
> +          ${dnsmasq} --test

```suggestion
          ${lib.getExe dnsmask} --test
```
