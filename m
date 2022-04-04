From: "peperunas" <peperunas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Deduplicate bintools wrapper for multilib support
Date: Mon, 04 Apr 2022 13:16:46 +0000
Message-ID: <166947.c1087544296@nixpkgs.nixlore.dev>
In-Reply-To: <166947@nixpkgs.nixlore.dev>
References: <166947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166947#issuecomment-1087544296
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314, I have added back the includes from `glibc_multi` as they are needed to have a stdlib.

Now, for some reason, the combined GCC's includes are not passed as `-idirafter <...>` to Clang. Unfortunately, fixing this (I have tested by passing the directories manually) leads to `libgcc` not being found when compiling a 32bit target.
