From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Small port type changes
Date: Fri, 18 Jun 2021 16:06:35 +0000
Message-ID: <127370.rc654543750@nixpkgs.nixlore.dev>
In-Reply-To: <127370.rc654538277@nixpkgs.nixlore.dev>
References: <127370@nixpkgs.nixlore.dev> <127370.rc654538277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127370#discussion_r654543750
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/subsonic.nix b/nixos/modules/services/misc/subsonic.nix
> @@ -37,7 +37,7 @@ let cfg = config.services.subsonic; in {
>        };
>  
>        httpsPort = mkOption {
> -        type = types.int;
> +        type = types.port;
>          default = 0;

Why would it?

from `lib/types.nix`:
```nix
port = ints.u16;
```
and
```nix
ints.u16 = unsign 16 65536;
```

This means that 0 is included. You can also see this under:
https://search.nixos.org/options?channel=unstable&show=services.httpd.virtualHosts.%3Cname%3E.listen.*.port&from=0&size=50&sort=relevance&query=virtualhost+port

where it says:
> Type    16 bit unsigned integer; between 0 and 65535 (both inclusive)
