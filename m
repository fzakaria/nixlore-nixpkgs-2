From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkDerivation doesn't support dot directories as src/srcs/sources
Date: Sun, 01 Jan 2023 20:41:21 +0000
Message-ID: <208615.c1368530910@nixpkgs.nixlore.dev>
In-Reply-To: <208615@nixpkgs.nixlore.dev>
References: <208615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208615#issuecomment-1368530910
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `./.` is not supposed to be used, then shouldn't throw an exception somewhere? And if dot directories aren't supported, then that should also throw an exception. I imagine the latter would require modifying this `setup.sh` either way and the former would require a change within `nix` itself.

The current situation, of ignoring dot-prefixed sources and mentioning to use `builtin.path` on an opinionated and non-official resources, isn't optimal.
