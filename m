From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wg-quick doesn't work with systemd-resolved
Date: Sun, 26 Sep 2021 14:07:26 +0000
Message-ID: <139526.c927312331@nixpkgs.nixlore.dev>
In-Reply-To: <139526@nixpkgs.nixlore.dev>
References: <139526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139526#issuecomment-927312331
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Since wg-quick itself uses resolvconf and has problems with systemd-resolved, this doesn't seem like a NixOS bug to me.
> 
> wg-quick works with both openresolv's resolvconf and systemd's resolvconf, depending on what's in PATH. This is a Nix bug.

That's not the point. If the system is configured to use systemd-resolved than we need to use systemd's resolvconf as it will use it's dbus api to set the nameserver. If wg-quick use the openresolv version it will attempt to update `/etc/resolv.conf`, which is incorrect. https://github.com/NixOS/nixpkgs/pull/139530 now allows users to provide a resolvconf and only fallback if there is no other around.
