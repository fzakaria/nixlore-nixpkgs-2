From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireguard: peer endpoints are set after the opportunities to set DNS configuration
Date: Mon, 18 Apr 2022 00:41:58 +0000
Message-ID: <169128.c1100984789@nixpkgs.nixlore.dev>
In-Reply-To: <169128@nixpkgs.nixlore.dev>
References: <169128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169128#issuecomment-1100984789
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you need to do split DNS, I suggest using systemd-resolve instead. This is what I use that works perfectly:

```
postSetup = ''
  ${pkgs.systemd}/bin/resolvectl dns    ${cfg.interface} 10.1.1.1
  ${pkgs.systemd}/bin/resolvectl domain ${cfg.interface} the.internal.domain
'';
```
