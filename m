From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] make-initrd-ng: use goblin instead of shelling out to patchelf and friends
Date: Mon, 01 Aug 2022 21:33:33 +0000
Message-ID: <183941.c1201746135@nixpkgs.nixlore.dev>
In-Reply-To: <183941@nixpkgs.nixlore.dev>
References: <183941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183941#issuecomment-1201746135
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * We have to keep dependencies up to date, which is historically not done well unless automated.

Yeah, we should probably configure dependabot for those libraries or move them into their own repository if they get big enough.

> * It adds more external code that we have to trust is implemented correctly.

I don't think that is different to adding new libraries to projects we don't develop. There is not really a standard about that either and usually we just do it.

> * Readers must now seek external documentation to contribute to or understand large parts of the `make-initrd-ng` program. It is no longer self-contained.

That is very similar for a lot of libraries we are already using.

> * Building `make-initrd-ng` now takes ~12s, compared to < 1s before. This greatly annoys me while iterating on changes to the program. (Maybe we can gets deps built in a separate derivation?)

12 seconds is still quite fast and we didn't boost the compile time to minutes.
If the standard rust tooling allows to do that, sure why not but 12 seconds is really not long.

---

We should try to keep dependencies minimal and only use them where it makes sense and the library saves us a lot of code duplication. Especially when dealing with complex topics we can save us a lot of development time by using majored libraries. Adding a crate for isEven/isOdd would be overkill.
