From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tnat64: init at 0.05
Date: Thu, 06 May 2021 06:44:21 +0000
Message-ID: <121714.c833270984@nixpkgs.nixlore.dev>
In-Reply-To: <121714@nixpkgs.nixlore.dev>
References: <121714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121714#issuecomment-833270984
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the only way is use a real NAT64 server. Try this config
```
nat64_prefix = 2a00:1098:2b::
```
and running `printf 'GET /plain HTTP/1.1\nHost: ipecho.net\n\n' | result/bin/tnat64 result-nc/bin/nc 34.117.59.81 80`. If it worked it should print the IPv4 address of the NAT64 server (46.235.231.114, it seems), not yours.
