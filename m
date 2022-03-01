From: "GrafBlutwurst" <GrafBlutwurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lazy evaluation of types of `listOf oneOf` causes option missing errors when inner types are submodules
Date: Tue, 01 Mar 2022 05:37:27 +0000
Message-ID: <158503.c1055040943@nixpkgs.nixlore.dev>
In-Reply-To: <158503@nixpkgs.nixlore.dev>
References: <158503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158503#issuecomment-1055040943
X-GitHub-Login: GrafBlutwurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't tried it yet, but wouldn't this be fixed to a degree by having submodules `check` actually trigger checking of the wrapped types? the same caveat would still apply albeit to a smaller degree. that is if your first entry in the oneOf is a structural subtype of a subsequent one it would be falsely picked up.

oneOf could ensure that for a given term exactly one type clause typechecks though that would change its semantics to be disjoint and i that might heavily mess with preexisting usage. It also may get computationally expensive in large definitions
