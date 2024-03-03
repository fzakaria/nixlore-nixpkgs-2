From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: implement `LD_FALLBACK_PATH` environment variable
Date: Sun, 03 Mar 2024 17:24:52 +0000
Message-ID: <248547.r1913046469@nixpkgs.nixlore.dev>
In-Reply-To: <248547@nixpkgs.nixlore.dev>
References: <248547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547#pullrequestreview-1913046469
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Anyways, I'd like to reiterate my stance here: default or not, this is a non-trivial patch against a large and critical package. So I don't consider this mergeable as long as we haven't heard at least some feedback from upstream, even if it's not fleshed out yet (regarding the ldd issue, they're probably the most qualified to help).

Also, I'm not sure if we should include that (and subsequently maintain it!) on our end given that the other workaround for packages like steam is to patch their shell scripts to deal with LD_LIBRARY_PATH properly.

And the other issue ("change a set of system libraries for a set of
 programs without changing the system default") doesn't seem applicable in the context of NixOS where DT_RUNPATH is used in build products which takes precedence over LD_FALLBACK_PATH. Or am I missing something here?
