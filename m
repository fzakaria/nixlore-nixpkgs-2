From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Cimg lockstep
Date: Sun, 30 Apr 2023 02:41:56 +0000
Message-ID: <228986.r1407045186@nixpkgs.nixlore.dev>
In-Reply-To: <228986@nixpkgs.nixlore.dev>
References: <228986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228986#pullrequestreview-1407045186
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me!

Paging @jtojnar if they had any comments about any of the changes, since they wrote most of this at some point

Also I did play around with bootstrapping `gmic_stdlib.h` and it's totally doable by compiling with a fake, mostly empty `gmic_stdlib.h` and then just doing `ninjaBuildPhase` twice, once before and once after generating the file. The complexity it adds is almost definitely not worth it though, so I still think the additional fetch is best for now (either until upstream decides to start adding the CMake files back to the tarballs or we decide on some other jank to replace it)

Reviewed-by: lilyinstarlight <lilyinstarlight@users.noreply.github.com>
