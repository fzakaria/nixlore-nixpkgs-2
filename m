From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces-scripted: remove network-setup unit if unused
Date: Thu, 23 Jun 2022 13:56:13 +0000
Message-ID: <176379.c1164440032@nixpkgs.nixlore.dev>
In-Reply-To: <176379@nixpkgs.nixlore.dev>
References: <176379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176379#issuecomment-1164440032
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot really say, except to note that my network setup is totally pedestrian (`config.networking.interfaces` is an empty list, no bridges or vlans or whatever fancy).  I do use zerotierone, but its module just adds a link under `system.network.links` and I don't see it influencing anything under `config.networking`, but of course I could be missing something here.

But if I understand https://github.com/NixOS/nixpkgs/blob/68c94a2786f071f7671cf86668954cfb57123b60/nixos/modules/tasks/network-interfaces-scripted.nix#L623 correctly, the two problematic services ("network-setup" and "network-local-commands") are always defined if systemd-networkd is not enabled (which it isn't in my case, because totally pedestrian).
