From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: implement `LD_FALLBACK_PATH` environment variable
Date: Tue, 11 Jun 2024 12:56:39 +0000
Message-ID: <248547.c2160699613@nixpkgs.nixlore.dev>
In-Reply-To: <248547@nixpkgs.nixlore.dev>
References: <248547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547#issuecomment-2160699613
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jeff-hykin 

Issue at hand (opinion): it is customary for other projects to break Nixpkgs software by abusing `LD_LIBRARY_PATH`. Even when we ourselves want to use environment variables to influence the library look up, we end up implementing monstrously complex solutions like NixGL and nixglhost, so as not to accidentally break things (as the devenv issue shows, we still do). AFAIU,[^1] this was not an issue when Nix* first chose to patchelf search paths directly into the binaries (as opposed to any alternative, e.g. using a per-dso `ld.so.cache` like Guix currently does). AFAIU Nixpkgs had got "broken" with the transition from DT_RPATH to DT_RUNPATH.

The fact that one could implement (and that Guix and flox have) an even more complex wrapper is not entirely orthogonal to this problem, but doesn't directly address it either. The ability to hijack ld.so's search mechanism in its entirety is very interesting, it's obvious a lot could be achieved by exploring that path (maybe we could even improve on the libc situation and create a wrapper that always chooses the "newest" libc/libstdc++), but I disagree that this is on-topic or that this is blocking. The only reason I see not to merge this is that this is likely to be removed or grow obsolete relatively fast - but I'm repeating myself and I promised to stop.

[^1]: Actually, I'm not familiar with the time line. Maybe it already was DT_RUNPATH, and maybe LD_LIBRARY_PATH has always been "breaking" for Nixpkgs. Was it?
