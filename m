From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mold: wrap with ld-wrapper
Date: Wed, 14 Sep 2022 20:17:01 +0000
Message-ID: <172452.c1247256961@nixpkgs.nixlore.dev>
In-Reply-To: <172452@nixpkgs.nixlore.dev>
References: <172452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172452#issuecomment-1247256961
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Linkers in nixpkgs are left unwrapped intentionally – our wrapper scripts are quite invasive and we want users to be able to deal with more low-level situations manually as well – outside of `stdenv` the wrapper scripts are useless anyways.

Therefore, you work should be split into `mold` and `mold-unwrapped` or similar. Additionally, the wrapped version should probably utilise `wrapBintools` (not sure where to pull the other bintools from best, maybe llvm?), so it can be used in a custom stdenv.
