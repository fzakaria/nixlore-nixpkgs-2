From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: revert change to RuntimeDirectoryMode
Date: Thu, 13 Jul 2023 15:01:03 +0000
Message-ID: <242863.c1634403319@nixpkgs.nixlore.dev>
In-Reply-To: <242863@nixpkgs.nixlore.dev>
References: <242863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242863#issuecomment-1634403319
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do not understand what the benefit of doing so would be.
> It feels to me like diverging from upstream, just for the sake of it.

The benefit of sockets is that not only users owning them or part of the group of the socket can talk to them. If we make it world readable we are losing that advantage. 

> (taken from the linked comment) is much worse, as it allows read-access to `/var/lib/gitea/`.

Just for my understanding: so we should also not be doing https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/nextcloud.nix#L1037 ?

> Also, I'd say a user assumes `server.UNIX_SOCKET_PERMISSION` to just work™ (like any other option; which it doesn't now).
> Meaning, we need a change either way IMHO.

Yes, we need to do something here.
