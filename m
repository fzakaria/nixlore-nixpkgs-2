From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: implement `LD_FALLBACK_PATH` environment variable
Date: Sun, 10 Mar 2024 20:31:09 +0000
Message-ID: <248547.c1987353545@nixpkgs.nixlore.dev>
In-Reply-To: <248547@nixpkgs.nixlore.dev>
References: <248547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547#issuecomment-1987353545
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh is RT_RPATH evaluated before $LD_PRELOAD?

I believe it's not?

> I agree that `RT_RPATH` is a better solution.

I believe what we want is

1. A `DT_RUNPATH` with a higher priority, but not necessarily the `DT_RPATH` (different priorities but also different scoping rules, and I don't know what the motivation for the latter was).
2. "`LD_LIBRARY_PATH` which doesn't break RUNPATHs" - this is `LD_FALLBACK_PATH`.
3. "`LD_LIBRARY_PATH` for overriding RUNPATHs" - this is `LD_LIBRARY_PATH` as it is, but it's commonly abused for (2).

If not for the tradition of abusing `LD_LIBRARY_PATH` where `LD_FALLBACK_PATH` would have been sufficient, I believe we'd not be asking for a higher priority `DT_RUNPATH`

> the problem where LD_LIBRARY_PATH behaves differently between Mac and Linux.

Could you please elaborate on this?

> I disagree here: glibc is a mission-critical package, so I think it's appropriate to be extra-careful.

Which is why the PR does not modify anything about the default glibc, but only exposes the patch behind an opt-in flag?

> Personally, I think a better solution is to add pkgsGlibcLdFallback like I did in the new patch

Just to make sure we're on the same page: I suppose this would mean spending compute on the bootstrap again, just for the sake of some steam/cuda?
