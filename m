From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mattermost: huge rewrite/refactor
Date: Sun, 30 Oct 2022 00:31:27 +0000
Message-ID: <198040.c1296037780@nixpkgs.nixlore.dev>
In-Reply-To: <198040@nixpkgs.nixlore.dev>
References: <198040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198040#issuecomment-1296037780
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The biggest change in this PR is the removal of the plugins option which doesn't work as expected anyway as it requires the user to manually install the plugins via mmctl which defeats its purpose
> 
> This isn't how it works. We actually build a plugin derivation and link it at startup. Did you have another usecase in mind?

But that does not actually work as it is read-only and mattermost tried to unpack the bundle and move it to somewhere else and also write to it which it can't do because it's inside the store.
