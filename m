From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 6.2.0 -> 7.0.0
Date: Tue, 29 Mar 2022 20:30:01 +0000
Message-ID: <165291.c1082344067@nixpkgs.nixlore.dev>
In-Reply-To: <165291@nixpkgs.nixlore.dev>
References: <165291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165291#issuecomment-1082344067
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais I haven't yet finished the rebuild purely with`nix-build`, but manually building with `./configure` and `make` in the environment coming from `nix-build $NIXPKGS --run-env -A qemu` works with the following patches: https://github.com/willcohen/nixpkgs/commit/1e94307c0a4dc3034536a8eabb2e7dfd6fe1822d. That is a single commit beyond what's on this PR. Feel free to cherry-pick/squash/whatever into this PR as needed (and I'll follow up with confirmation that nix-build fully works on that revision).

Summary: there's only two commits at issue. The clipboard one from before has been reworked into a `.patch` since it no longer cleanly reverts, but there's one more about the adjusted about panel that still reverts cleanly, so I figured it's okay to leave it in as `fetchpatch`. Let me know if you'd like that in a patch too, as discussed above when more reversions seemed to be needed
