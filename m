From: "MadGQL" <MadGQL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aria2: fix aria2 module listen-port and firewall settings
Date: Sun, 13 Dec 2026 19:48:56 +0000
Message-ID: <600585.c7679179429@nixpkgs.nixlore.dev>
In-Reply-To: <600585@nixpkgs.nixlore.dev>
References: <600585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600585#issuecomment-7679179429
X-GitHub-Login: MadGQL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213194856.EgIuIj9bI21Vc91AJJt4WXbk_qraGekhpFl5IQGXOXM@z>

> what is wrongly defined for `listen-port`?

"listen-port" is actually the TCP port for BitTorrent downloads, "dht-listen-port" is the real UDP port for DHT and tracker.

aria2 manual:

> --dht-listen-port=<PORT>...[¶](https://aria2.github.io/manual/en/html/aria2c.html#cmdoption-dht-listen-port)
> Set UDP listening port used by DHT(IPv4, IPv6) and UDP tracker. Multiple ports can be specified by using ,, for example: 6881,6885. You can also use - to specify a range: 6881-6999. , and - can be used together. Default: 6881-6999
>
> Note
>
> Make sure that the specified ports are open for incoming UDP traffic.

> --listen-port=<PORT>...[¶](https://aria2.github.io/manual/en/html/aria2c.html#cmdoption-listen-port)
> Set TCP port number for BitTorrent downloads. Multiple ports can be specified by using ,, for example: 6881,6885. You can also use - to specify a range: 6881-6999. , and - can be used together: 6881-6889,6999. Default: 6881-6999
>
> Note
>
> Make sure that the specified ports are open for incoming TCP traffic.
