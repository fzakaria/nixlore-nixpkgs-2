From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovim master crashes when spawning a process from libuv
Date: Mon, 09 Aug 2021 18:42:20 +0000
Message-ID: <132433.c895452316@nixpkgs.nixlore.dev>
In-Reply-To: <132433@nixpkgs.nixlore.dev>
References: <132433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132433#issuecomment-895452316
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I wonder it's actually a packaging issue. In https://github.com/NixOS/nixpkgs/pull/110837/commits/58ba227160122cea95df57ce71edd44e44e4e233 I added `"-DUSE_BUNDLED=OFF"` to be consistent with the upstream flake at that time (https://github.com/neovim/neovim/blob/2bcf18deaa32ad371b6de349b353d42e9b1c9ea0/contrib/flake.nix#L25).
The flake has been since updated and this line was removed upstream in https://github.com/neovim/neovim/commit/de909bf48b5b845602204d84597af38a93a6ebd1
I will open a PR for removing this option - judging by the discussion in https://github.com/neovim/neovim/issues/15054 it seems that it would fix the issue. We have no reason to use system libraries anyway as far as I understand.
