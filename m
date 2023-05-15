From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keyd: run systemd service as root user not dynamic
Date: Mon, 15 May 2023 09:34:12 +0000
Message-ID: <226490.r1426158106@nixpkgs.nixlore.dev>
In-Reply-To: <226490@nixpkgs.nixlore.dev>
References: <226490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226490#pullrequestreview-1426158106
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

not terribly enthused about having to run this as root, but if that's the only way it works properly then so be it. we should add a few more hardenings though, many of which are implied by DynamicUser:
- NoNewPrivileges
- RestrictNamespaces
- RestrictSUIDSGID
- PrivateTmp
- RemoveIPC
- SystemCallFilter!
- RestrictAddressFamilies for all families (probably, does keyd need any networking?)
- PrivateNetwork (same as above, extra layer of defense)
