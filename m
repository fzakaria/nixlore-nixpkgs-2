From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocfft: split kernel compilation into separate derivations
Date: Thu, 01 Jun 2023 20:14:37 +0000
Message-ID: <230881.c1572714152@nixpkgs.nixlore.dev>
In-Reply-To: <230881@nixpkgs.nixlore.dev>
References: <230881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230881#issuecomment-1572714152
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's building good so far. As for the LLD issue, I would suggest making a `rocmClangNoLLDStdEnv` with an overridden ``clang`` (``clangNoLLD``?) in `pkgs/development/compilers/llvm/rocm/default.nix` and setting `rocfft` in `all-packages.nix` to use `rocmClangNoLLDStdEnv`. (Edit: This may be a bad idea and could result in OOM)
So far LGTM.

Would love to have you as a maintainer, good work!
