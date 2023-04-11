From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] playwright: 1.27.1 -> 1.31.1
Date: Tue, 11 Apr 2023 18:52:49 +0000
Message-ID: <214939.c1503926268@nixpkgs.nixlore.dev>
In-Reply-To: <214939@nixpkgs.nixlore.dev>
References: <214939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214939#issuecomment-1503926268
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have rebased against the current master and did some changes along the way:
* playwright-python is now at the latest 1.31.x release, I did not want to advance it further as already a dependency changed again (greenlet 1.x -> 2.x)
* I have re-ordered the commits for convenience while testing under darwin, @yrd if you drop the latest commit, you will have mac support again to report back whether the binaries simply work :+1: 

Regarding the firefox situation: I think that _if_ nixpkgs wants to support playwright + firefox, it should try to package the upstream patched binary and make it run instead of producing a similar patched binary with the nixpkgs firefox derivation. The main reason is that playwright is a e2e testing framework and environments should be quite reproducible so that it makes sense. Replacing binaries changes the environment drastically (like it does not work at all and all your tests fail under NixOS :laughing:). Patching them to make them work under NixOS only will produce NixOS issues like dynamic linker, patchelf etc. but not fundamental issues like version mismatch (playwright assumes it's firefox x, but nixpkgs replaced it with y) or missing APIs.
After this PR, https://github.com/NixOS/nixpkgs/pull/197899 should be rebased and firefox support can be added again through the upstream binary. WDYT?
