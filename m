From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/adguardhome: improve configFile creation
Date: Thu, 27 Jan 2022 22:02:30 +0000
Message-ID: <156547.c1023677950@nixpkgs.nixlore.dev>
In-Reply-To: <156547@nixpkgs.nixlore.dev>
References: <156547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156547#issuecomment-1023677950
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Currently, bind_host and bind_port get set through individual setting options.
>
> No, they don't. AdGuard has two `bind_host` and `bind_port` settings:
>
>     * In the root level of the config, which dictates the address for the web interface (and is configured by `services.adguardhome.host` and `.port`,
>
>     * Under the `dns` tree (which can also be written as a list under the key `bind_hosts`). This sets the address of the DNS server.
>
>
> This is an important difference, and both need to be set.

Good point, I didn't see the `"dns"` prefix. The setting `dns.bind_host` is not required after version `v0.106.0` <https://github.com/AdguardTeam/AdGuardHome/wiki/Configuration#configuration-file>

I've added en extra line to cover the case pre `v0.106.0` and make it more consistent.
https://github.com/NixOS/nixpkgs/blob/8f08fd463f420d2dbf48baa4648cc877613e3e7a/nixos/modules/services/networking/adguardhome.nix#L15-L19
