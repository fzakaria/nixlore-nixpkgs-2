From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl-impersonate: init at 0.5.4 and replace curl-impersonate-bin
Date: Wed, 16 Nov 2022 01:32:18 +0000
Message-ID: <194310.c1316147527@nixpkgs.nixlore.dev>
In-Reply-To: <194310@nixpkgs.nixlore.dev>
References: <194310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194310#issuecomment-1316147527
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We don't actually have a rule that all de-vendorable dependencies must be de-vendored in

We do not have literally everything written into rules. If the library is normally a system wide one then it should always be used unless there is a strong reason not to. Otherwise we would have hundreds of duplicated and security patches would be impossible to apply.

> if upstream falls way behind on version numbers of these dependencies, then I will declare it dead and mark the package insecure, to alleviate that concern

Those are all actions we need to check once in a while which makes more work. And the hardest part is remember doing that and I can guarantee you that it will be slowly forgotten in a while. I personally have zero trust in upstreams to properly update dependencies. 


If a package needs a dependency with custom patches then we can either use the vendored one or apply the patch on top of our package.

---


There is no technically reason to not use our libraries, or is there other than it could fail with later updates? That would apply to probably every other package, too, so that is acceptable.
