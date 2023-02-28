From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaper: add curl and libxml2 ld_library_path deps
Date: Tue, 28 Feb 2023 04:19:51 +0000
Message-ID: <213500.c1447554049@nixpkgs.nixlore.dev>
In-Reply-To: <213500@nixpkgs.nixlore.dev>
References: <213500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213500#issuecomment-1447554049
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can solve the `libstdc++` one at least - adding `stdenv.cc.cc.lib` to the `LD_LIBRARY_PATH`. (it's already in buildinputs)
I'm guessing things seem to work without it, but something like attempting to use exceptions may trip over an unresolved symbol. If it's explicitly referenced - let's do it.

For curl - I have no idea at the moment. I may dig into that at some point, but for now I'd be happy with adding `stdenv.cc.cc.lib` and merging this.
