From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtbase depends on gdb via valgrind
Date: Sat, 31 Dec 2022 00:56:17 +0000
Message-ID: <208246.c1368137385@nixpkgs.nixlore.dev>
In-Reply-To: <208246@nixpkgs.nixlore.dev>
References: <208246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208246#issuecomment-1368137385
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the `propagatedBuildInputs`, they should have been in dev output, but `qtvirtualkeyboard` and `qtdoc` do not have dev output, adding it back should be enough. For `qtestmouse.h`, it should be of the same problem as in https://github.com/NixOS/nixpkgs/pull/192778, maybe we should add that `NIX_CFLAGS_COMPILE` in the hooks of qtbase, or we can fix this ad-hoc.
