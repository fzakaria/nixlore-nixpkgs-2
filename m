From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ppp: 2.4.9 -> 2.5.0
Date: Wed, 26 Apr 2023 07:07:39 +0000
Message-ID: <217132.c1522896783@nixpkgs.nixlore.dev>
In-Reply-To: <217132@nixpkgs.nixlore.dev>
References: <217132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217132#issuecomment-1522896783
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says b65e9775fb4dc633978ec67156415cb32df661af `ppp: 2.4.9 -> 2.5.0` broke `networkmanager-1.42.6` in `staging`:

```
$ nix build --no-link -f. -L networkmanager
...
networkmanager> ../src/core/ppp/nm-pppd-plugin.c: In function 'nm_phasechange':
networkmanager> ../src/core/ppp/nm-pppd-plugin.c:128:34: error: 'ifname' undeclared (first use in this function); did you mean 'tzname'?
networkmanager>   128 |         ifindex = if_nametoindex(ifname);
networkmanager>       |                                  ^~~~~~
networkmanager>       |                                  tzname
```
