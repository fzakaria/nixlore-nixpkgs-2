From: "anpandey" <anpandey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireguard: Peer name resolution fails with dnscrypt-proxy2 enabled
Date: Thu, 12 May 2022 12:12:32 +0000
Message-ID: <171079.c1124915055@nixpkgs.nixlore.dev>
In-Reply-To: <171079@nixpkgs.nixlore.dev>
References: <171079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171079#issuecomment-1124915055
X-GitHub-Login: anpandey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a bit of investigation, `wg` isn't actually doing anything different from programs like `curl` for DNS resolution.

This is happening because dnscrypt starts listening for requests only after it detects the network is up. If `wireguard-wg1-peer-xxxx.service` starts before that, my guess is wg quits entirely (probably because it's getting a connection refused) instead of retrying in cases like when the network is down.
