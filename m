From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: cleanup overrides
Date: Wed, 21 Apr 2021 16:11:04 +0000
Message-ID: <119356.c824183676@nixpkgs.nixlore.dev>
In-Reply-To: <119356@nixpkgs.nixlore.dev>
References: <119356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119356#issuecomment-824183676
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would have thought we'd always want to use self when adding an overridden plugin as a dependency of another plugin. 

`self` will refer to the package set with all overlays applied, and `super` should be the package set before your overlay is applied. If we do need to reference overriden plugins, then yes, they should reference `self`. So I think it would be worthwhile :)
