From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: define used hook variables
Date: Fri, 10 Dec 2021 22:39:53 +0000
Message-ID: <150080.c991351532@nixpkgs.nixlore.dev>
In-Reply-To: <150080@nixpkgs.nixlore.dev>
References: <150080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150080#issuecomment-991351532
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've tried to remove the kludge,

I assume you’re referring to #147629—it’s helpful to link related issues and PRs rather than making the reader search.

> but bash (even 5.x) doesn't like empty arrays being derefenced in that situation (not really sure why).

I thought I [explained](https://github.com/NixOS/nixpkgs/pull/147629#pullrequestreview-817203881) why. In short, those were not empty and not arrays.

The syntax in question is documented well, and I really recommend reading about it in the [Bash manual](https://www.gnu.org/software/bash/manual/html_node/Shell-Parameter-Expansion.html) and/or the [POSIX specification](https://pubs.opengroup.org/onlinepubs/9699919799/utilities/V3_chap02.html#tag_18_06_02) if you want to mess with it.

> Yeah the problem here is that we use `-u` to not allowed undefined variables, but bash has a special syntax to allow deferencing of undefined variables anyways.

The indirection syntax `${!foo}` is Bash-specific, but the use-default-value syntax `${foo-…}` and use-alternative-value syntax `${foo+…}` are POSIX and not Bash-specific.

> To give a chance to other shells, I'm adding a definition for those variables.

This has no connection with any of the above. `set -u; declare foo; echo "$foo"` is still an error. So I don’t see what problem this PR is supposed to solve?
