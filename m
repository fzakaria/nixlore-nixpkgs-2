From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireguard: add options to punch-through non-symmetric NATs
Date: Thu, 04 Nov 2021 02:26:24 +0000
Message-ID: <128014.c960382792@nixpkgs.nixlore.dev>
In-Reply-To: <128014@nixpkgs.nixlore.dev>
References: <128014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128014#issuecomment-960382792
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [X] Increase `services.wireguard.${iface}.peers.[].endpointsUpdater.refreshSeconds` to 60s : no longer set it equal to `persistentKeepalive` which may be as low as 1s! but use a more sensible default likely responsive enough for most use cases, 60s is the default `net/ipv4/tcp_fin_timeout` so it saves a bit of space in the conntrack table of the announcing peer (`ss --numeric -o state time-wait dst 192.168.42.0/24`), and might also save a little bit more of bandwidth/battery for mobiles.
- [X] Improve `description`s
