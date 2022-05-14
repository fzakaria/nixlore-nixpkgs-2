From: "anpandey" <anpandey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireguard: Peer name resolution fails with dnscrypt-proxy2 enabled
Date: Sat, 14 May 2022 21:48:04 +0000
Message-ID: <171079.c1126816176@nixpkgs.nixlore.dev>
In-Reply-To: <171079@nixpkgs.nixlore.dev>
References: <171079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171079#issuecomment-1126816176
X-GitHub-Login: anpandey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a workaround to have systemd do the retries since `wg` thinks it's an unrecoverable error:

```nix
systemd.services."wireguard-wg1-peer-xxxxx-refresh" = {
  serviceConfig = {
    Restart = "on-failure";
    RestartSec = 60;
  };
};
```
