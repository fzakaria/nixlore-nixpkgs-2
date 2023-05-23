From: "seberm" <seberm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-ipmi-exporter: allow AF_UNIX address family
Date: Tue, 23 May 2023 18:48:23 +0000
Message-ID: <233659.rc1202851771@nixpkgs.nixlore.dev>
In-Reply-To: <233659.rc1202829670@nixpkgs.nixlore.dev>
References: <233659@nixpkgs.nixlore.dev> <233659.rc1202829670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233659#discussion_r1202851771
X-GitHub-Login: seberm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/ipmi.nix b/nixos/modules/services/monitoring/prometheus/exporters/ipmi.nix
> @@ -37,5 +37,6 @@ in {
>      ] ++ extraFlags);
>  
>      ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
> +    RestrictAddressFamilies = [ "AF_UNIX" ];

I also use ipmi over network. I am testing it by adding following code to my `configuration.nix`:

```
  systemd.services.prometheus-ipmi-exporter = {
    serviceConfig.RestrictAddressFamilies = [
      "AF_UNIX"
    ];
  };
```

When I deploy the service, all the required address families are there and everything works:

```
$ systemctl cat prometheus-ipmi-exporter.service | grep RestrictAddressFamilies
RestrictAddressFamilies=AF_INET
RestrictAddressFamilies=AF_INET6
RestrictAddressFamilies=AF_UNIX
```

It seems the `AF_UNIX` family gets merged with other families specified in https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/monitoring/prometheus/exporters.nix#LL213C74-L213C74 . But I am not the expert :).

I don't think we want to use `none` value here:
> When "none" is specified, then all address families will be denied.

- https://www.freedesktop.org/software/systemd/man/systemd.exec.html#RestrictAddressFamilies=
