From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cross-compilation llvm_12 for aarch64 broken (ncurses linking)
Date: Wed, 23 Jun 2021 20:55:09 +0000
Message-ID: <127946.c867151278@nixpkgs.nixlore.dev>
In-Reply-To: <127946@nixpkgs.nixlore.dev>
References: <127946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127946#issuecomment-867151278
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To me this looks like a failure to compile the native `llvm-config` which would run on the *build platform* (`$dev/bin/llvm-config-native`). This also makes sense since `ncurses` is in `propagatedBuildInputs`, so its host version would be used.

Not sure what the precise change to fix this would need to be, can't look into it today.
