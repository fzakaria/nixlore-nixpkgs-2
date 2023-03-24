From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Maintain poetry2nix within nixpkgs
Date: Fri, 24 Mar 2023 10:49:16 +0000
Message-ID: <219087.c1482604354@nixpkgs.nixlore.dev>
In-Reply-To: <219087@nixpkgs.nixlore.dev>
References: <219087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219087#issuecomment-1482604354
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Citation needed.

The last 3 discussions we had in the python nixos matrix chat about that.

> There are plenty of people in the community who would prefer that packages lock their own Python dependencies.

This would create the same problem Golang and rust and potentially others ecosystems have: for a distro unfixable security issues. See #141368 for an example which is only a problem because of vendoring and realistically cannot be fixed unless we vendoring is broken.

From my experience Python developers do not create high quality lock files and update them in a timely manner, often lacking multiple months if not a year behind. Also for biennial issues, often caused by tests which assert literal string outputs, dependencies get pinned to old versions not temporarily, but for a long time and that is somehow an accepted fix. Also some pinning is a none issue for nixpkgs like that cryptography requires rust to build since a good amount of time and some people still pin it to before that.

> This needs way more elaboration.

For every change in poetry2nix we need to take a d-tour over upstream and then update vendoring. This is not ideal for projects that live so close together.

---

> I would still like to see more use of poetry2nix and similar solutions in nixpkgs

On a personal note: I am strongly opposed to that. Build systems that pin dependencies instead of declaring wide versions range and allow no easy escape hatch to easily inject security patches, make maintaining a distro/package set unnecessarily hard and tedious. Always relying on upstream to fix security updates in a timely manner is not reliable and patching lock files creates unnecessary work. Especially for projects which are not actively maintained using the upstream lock file is not more correct but more often a security nightmare if anything that touches crypto is used.

Take `golang.org/x/sys` as an example which required a bump in every single go package to support aarch64-darwin which was really tedious because go is really strict how it's lock files must look.
If that package would not be vendored in or be in a lock file, we could have updated that one package and be done.

If I update cryptography to fix a security issue, I want that to be updated everywhere immediately.
