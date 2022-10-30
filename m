From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mattermost: huge rewrite/refactor
Date: Sun, 30 Oct 2022 21:12:04 +0000
Message-ID: <198040.c1296352076@nixpkgs.nixlore.dev>
In-Reply-To: <198040@nixpkgs.nixlore.dev>
References: <198040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198040#issuecomment-1296352076
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah. I ran into the same thing. You kind of have to set that directory up beforehand :-(

Which is why I think the current plugins "support" is kinda meaningless so we should take it out before we do it properly by either patching the Go code or running mattermost inside an FHSUserEnv.

The problem with the current approach of patchelfing is that it's dynamically linked to libraries in the current state of the nix store, so if you GC it should break, I think? Too much manual work for a barely functioning implementation.
