From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems/inspect.nix: replace isPowerPC with isPower32BigEndian
Date: Thu, 28 Apr 2022 11:58:53 +0000
Message-ID: <168113.r956303955@nixpkgs.nixlore.dev>
In-Reply-To: <168113@nixpkgs.nixlore.dev>
References: <168113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168113#pullrequestreview-956303955
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Sorry, I hope I'll manage to clear up the misunderstanding this time!

My request was not to change how any predicate is *named*, but *which predicate is used* in certain places.

For GHC I can say it with some confidence: Where the predicate is used we decide whether the GHC `-fasm` backend is available or we have to use LLVM. From looking at the code, GHC's Power(PC) backend supports both 32 and 64 bits as well as both endianess settings. Therefore we should check for the CPU family instead of a specific subarchitecture in that place (see the suggestions).

(My suspicion is that it is similar for other uses you touched in this PR, but I guess we shouldn't change anything without checking probably which I haven't so far.)
