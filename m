From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: optionally disable overriding fileSystems
Date: Wed, 21 Jun 2023 00:23:53 +0000
Message-ID: <238847.c1599768483@nixpkgs.nixlore.dev>
In-Reply-To: <238847@nixpkgs.nixlore.dev>
References: <238847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238847#issuecomment-1599768483
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basically, Netboot base stuff changes the filesystem in an important way
where the virt override breaks the test setup, therefore, it needs to
disable the virt filesystem override.
You can take a look to the diff of my PR to see how I achieve that, I'm not
super satisfied about the netboot stuff having knowledge about
virtualization test context :/.

So your PR has some relation to those problems. My solution was the
mapAttrs after entire days of working on that, I'm not sure still though.

Le mer. 21 juin 2023 à 02:20, nikstur ***@***.***> a écrit :

> let's discuss it in the context of the "repair Netboot testing" PR
>
> Not really clear how they relate to each other, but I'm sure you can
> enlighten me ;)
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/238847#issuecomment-1599766075>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AACMZRBJMFNEF44MQUAIJ5LXMI44PANCNFSM6AAAAAAZN6GTAM>
> .
> You are receiving this because your review was requested.Message ID:
> ***@***.***>
>
