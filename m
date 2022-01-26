From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Provide NSS modules globally, make nscd unnecessary (v2)
Date: Wed, 26 Jan 2022 13:27:23 +0000
Message-ID: <155655.c1022196466@nixpkgs.nixlore.dev>
In-Reply-To: <155655@nixpkgs.nixlore.dev>
References: <155655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155655#issuecomment-1022196466
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not in favor of this. While `nscd` has its problems, every other proposed solution is significantly worse and more painful. E.g. requiring a bunch of impure `/run/nss-modules-${word_size}-${glibc_version}/lib` symlinks means that you just can't run an arbitrary Nix closure anymore; you have to make sure that a symlink for the exact version of Glibc used by that closure exists in `/run`, and there is no obvious way for users to figure out how to do that. It's also not clear how this would work on non-NixOS systems.

My experience with OpenGL (`/run/opengl-drivers`) is that after any major NixOS upgrade, old closures that use OpenGL simply stop working. So I have very little faith in this approach.

I think it may be worthwhile to allow the NSS modules location to be overriden via environment variables. That allows people to build pure closures containing the NSS modules they need in particular environments, rather than requiring them to create `/run/nss-modules` symlinks that they may not be privileged to do. See #111194.
