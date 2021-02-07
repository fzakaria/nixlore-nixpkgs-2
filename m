From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.eventlet: 0.30.0 -> 0.30.1
Date: Sun, 07 Feb 2021 18:50:33 +0000
Message-ID: <111717.c774731767@nixpkgs.nixlore.dev>
In-Reply-To: <111717@nixpkgs.nixlore.dev>
References: <111717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111717#issuecomment-774731767
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To make `pythonImportsCheck` work we'd need to redirect calls to `/etc/protocols` and `/etc/resolv.conf`, like it is done in `python3Packages.cassandra-driver`.

I tried adding the following to `preCheck`, but that doesnt' seem to work for `pythonImportsCheck`. Do you have any input? @jonringer

```sh
echo "nameserver 127.0.0.1" > resolv.conf
export NIX_REDIRECTS=/etc/protocols=${iana-etc}/etc/protocols:/etc/resolv.conf=$(realpath resolv.conf)
export LD_PRELOAD=${libredirect}/lib/libredirect.so
```
