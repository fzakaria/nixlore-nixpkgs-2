From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: define used hook variables
Date: Sat, 11 Dec 2021 00:17:41 +0000
Message-ID: <150080.c991387909@nixpkgs.nixlore.dev>
In-Reply-To: <150080@nixpkgs.nixlore.dev>
References: <150080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150080#issuecomment-991387909
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. The manual [says](https://www.gnu.org/software/bash/manual/html_node/Arrays.html) “An array variable is considered set if a subscript has been assigned a value”, which implies an empty array is not considered set. There was a [change](https://git.savannah.gnu.org/cgit/bash.git/tree/CHANGES?h=bash-4.4#n62) in Bash 4.4 such that `${a[@]}` no longer trips `set -u`, but I guess that doesn’t apply to indirect references.

> * clarify what variables are actually being used in stdenv

Okay, modulo the `shellcheck disable=SC2034` comment.

Although, since no code enforces or relies on the `declare` statements corresponding to the variables actually being used, I suspect this list will grow stale. And would we really want the addition of (say) a Maven-specific hook to trigger rebuilds of every derivation using `stdenv`?

> * doing variable expansion with an undefined variable under `set -u` was problematic with another shell.

Which shell? Perhaps a bug should be filed with that shell? Does the `declare` statement affect the behavior in that shell?
