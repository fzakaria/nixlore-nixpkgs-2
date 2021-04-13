From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: cleanup overrides
Date: Tue, 13 Apr 2021 20:07:06 +0000
Message-ID: <119356.c819019006@nixpkgs.nixlore.dev>
In-Reply-To: <119356@nixpkgs.nixlore.dev>
References: <119356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119356#issuecomment-819019006
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When making the other changes I noticed that the use of `self` and `super` doesn't seem to be consistent when specifying the `dependencies` attribute. For example, some plugins listed in `dependencies` that have their own overrides are referenced using `self`, but more often than not `super` is used. I would have thought we'd always want to use `self` when adding an overridden plugin as a dependency of another plugin. If that's right, and I'm not confused about something here, I'd expect that we'd want to default to using `self` in these situations, so that dependencies will always use the overridden version of a plugin if it exists.

If that's correct, then as part of this cleanup, I'd be happy to go through any overrides that specify `dependencies` and change `self` to `super` unless there's an obvious reason the `super` should be used in any individual case.
