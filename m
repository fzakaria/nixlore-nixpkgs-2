From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] separateDebugInfo: allow any reasonable length of build ID
Date: Sat, 25 Feb 2023 17:42:50 +0000
Message-ID: <146275.c1445167145@nixpkgs.nixlore.dev>
In-Reply-To: <146275@nixpkgs.nixlore.dev>
References: <146275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146275#issuecomment-1445167145
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(thanks to @rrbutani  I could obtain such an executable with short build id as follows:
```nix
with import ./. { };
(sl.override { stdenv = pkgsLLVM.stdenv; }).overrideAttrs (old:
{
  separateDebugInfo = true;
  nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [ pkgs/build-support/setup-hooks/separate-debug-info.sh ];
})
```
)


About tooling: nixseparatedebuginfod can handle such short buildids.

About collisions: I agree with @vcunat that even if hydra may one day contain collisions, the probability that the debuginfo you need is affected is quite low. To give concrete numbers I have currently 18618 distinct build ids on my system, and if I'm doing the math right, the probability that I'm affected if I asked nixseparatedebuginfod to download the debuginfo for them all is 1-product(1-k/(2^64), k, 1, 18618) so 9.39592755809e-12. This is low enough for me. For this reason we can accept such short build ids.

But it would be nice if we can have lld produce the same length of build ids as ld as @rrbutani suggests is possible.

Concretely I am in favor of this change, modulo the bash syntax for comparison, and the fact that we still disable separatedebuginfo for the llvm stdenv (https://github.com/NixOS/nixpkgs/blob/cc9c837aa23a08b18bdda489dbe9728c5aa88466/pkgs/stdenv/generic/make-derivation.nix#L165, discovered by @rrbutani ) so except for the case of firefox which calls clang itself we kind of never get those buildids.

We can change the kind of buildids lld produces later if deemed desirable.
