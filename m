From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] abseil-cpp: lock in provided vocabulary type
Date: Thu, 20 Oct 2022 08:25:47 +0000
Message-ID: <196718.c1285134641@nixpkgs.nixlore.dev>
In-Reply-To: <196718@nixpkgs.nixlore.dev>
References: <196718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196718#issuecomment-1285134641
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But how do we solve the cases when different instantiations of the same abseil release are present in a package closure?

Having them in the same package closure isn’t a problem. I can even load `or-tools` and `tensorflow` into the same Python process because the `abseil-cpp` in `or-tools` is statically linked.

Having them in the same link command would be a problem. Is that a problem we have? Seems to me the appropriate response is “don’t do that, then”—just like it would be if you tried to link both `qt514` and `qt515` or the many other pairs of incompatible libraries that exist for good reasons in Nixpkgs.

> This is still an issue with static linking, thankfully it should fail when linking a shared object or executable and not at runtime.

If you write an incorrect derivation, a build failure sounds like the right result to me.
