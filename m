From: "mroi" <mroi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: impossible to link (ld / clang) liboping on macOS Big Sur 11 Beta
Date: Thu, 21 Jan 2021 18:39:36 +0000
Message-ID: <91748.c764854805@nixpkgs.nixlore.dev>
In-Reply-To: <91748@nixpkgs.nixlore.dev>
References: <91748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91748#issuecomment-764854805
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like a different issue. Just briefly: `LD_LIBRARY_PATH` is only effective at runtime and only on Linux. This issue is about link-time issues on Darwin/macOS.

Your problem looks like you need to provide the `-L/usr/local/lib` option to your compiler/linker, which is commonly done in Makefiles by setting `LDFLAGS += -L/usr/local/lib`.

If you still think this is a Nix problem, it’s probably best to open a fresh issue on GitHub.
