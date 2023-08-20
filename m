From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-08-11
Date: Sun, 20 Aug 2023 00:31:39 +0000
Message-ID: <248496.c1685140428@nixpkgs.nixlore.dev>
In-Reply-To: <248496@nixpkgs.nixlore.dev>
References: <248496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248496#issuecomment-1685140428
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran `git bisect` twice to be sure, but 6f2b3ba027f0d74614ba1b21f15ea45b0beb0385 is what broke Swift. The problem is in in `makeClangWrapper`. It tries to modify the wrapper, which doesn’t work as expected because the `exec` statement is gone. 

https://github.com/NixOS/nixpkgs/blob/0b6f3e17dda02c9cf1e8edc6e411ba37093f09e2/pkgs/development/compilers/swift/compiler/default.nix#L126_L138

I think I have a fix. It’s building right now. It accommodates 6f2b3ba027f0d74614ba1b21f15ea45b0beb0385 without reverting it (since it’s needed by Darwin for clang 16).
