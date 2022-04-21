From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3: fix overriding of interpreters, closes #163639
Date: Thu, 21 Apr 2022 07:29:51 +0000
Message-ID: <169475.c1104815283@nixpkgs.nixlore.dev>
In-Reply-To: <169475@nixpkgs.nixlore.dev>
References: <169475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169475#issuecomment-1104815283
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That makes sense. I suppose we could filter derivations out of inputs.

Yeah, that's a far more palatable solution.
Additionally that would have the benefit of actually behaving as expected when overriding a dependency as `null`, but it wouldn't work as expected when a dependency is overriden with `overrideattrs`.

Tried that out in https://github.com/adisbladis/nixpkgs/commit/9203631a72b76edc851c92126697aebdb38856d9 and it also works just fine to build a cross compiled environment.
