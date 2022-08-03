From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectx: unpin go 1.17
Date: Wed, 03 Aug 2022 22:07:15 +0000
Message-ID: <184919.c1204534317@nixpkgs.nixlore.dev>
In-Reply-To: <184919@nixpkgs.nixlore.dev>
References: <184919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184919#issuecomment-1204534317
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `0.9.4` release only guarantees Go compatibility up to `1.14`

That is not what this field is about. Please read up what it does on https://go.dev/doc/modules/gomod-ref#go . It is actually quite the opposite and means the module will (probably) only work on that go version or a newer one.

> So really we should pin the build to go `1.14` in a perfect world.

No, we would miss a massive amount of improvements, security fixes and platform support.

> If we go the patch route, it should be upstreamed

https://github.com/ahmetb/kubectx/pull/360

> and then we can update the derivation to the new release.

Upstream will probably not immediately release a new version and that is fine. The change is quite low level and super safe to merge.
