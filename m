From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Stdenv overhaul `broken` flag
Date: Mon, 18 Oct 2021 11:29:57 +0000
Message-ID: <140325.r781914234@nixpkgs.nixlore.dev>
In-Reply-To: <140325@nixpkgs.nixlore.dev>
References: <140325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140325#pullrequestreview-781914234
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think this is a positive change, but possibly the wrong direction. Specifically, I am a bit sceptical that this will lead to `broken` being used in the wrong way, for the lack of a more appropriate alternative.

In my mind, `broken` is meant to mark known compilation failures which *should* work, preventing users from wasting their time building something that's going to fail. Basically `broken` says: This is a bug, pending resolution. For this use case a comment in the source is sufficient: The user is doing nothing wrong and someone is going to have to touch the nix expression in order to resolve the problem.

Especially given the Python change I've commented on below, I believe that this new feature will be (ab)used in order to show users that something they are trying to do is *unsupported*. In this case an error message is important, since the user is doing something they can not expect to work. We need a better mechanism here, since `meta.platforms` and `meta.badPlatforms` are extremely unexpressive (you can't even mark musl as unsupported via `badPlatforms` because it only handles (full) platform tuples). However, I don't think that it's the best way forward to use `broken` for this as well, since it carries the wrong implication: If a package can't be built with musl or clang, then it is not *broken* in this situation, since there is no reasonable way forward for us to *fix* this this situation.

Another concern I have here is the API change for `meta.broken`, but I'm having a hard time gauging how impactful it'd be. I certainly have code that relies on `broken` being a boolean. At the very least this would need an entry in the changelog and I think it'd be too rushed for 21.11 — we should give ourselves at least a release cycle to figure out any problem arising from this change, if it is made.
