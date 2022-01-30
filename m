From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] isabelle: Prebuild HOL session
Date: Sun, 30 Jan 2022 14:13:33 +0000
Message-ID: <154272.c1025152310@nixpkgs.nixlore.dev>
In-Reply-To: <154272@nixpkgs.nixlore.dev>
References: <154272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154272#issuecomment-1025152310
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case someone finds this PR and wonders why Isabelle still rebuilds the `HOL` heap image: **Delete your `$HOME/.isabelle/heaps`** directory. If you used an earlier version of the package, isabelle built the heap image for HOL and Pure there. As the heaps in `$HOME/.isabelle` are preferred to the one in the isabelle install directory, and the heaps there are out of date, isabelle rebuilds them.

TL;DR: Delete `$HOME/.isabelle/heaps`, will avoid rebuilding HOL yourself
