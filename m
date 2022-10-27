From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper/setup-hook.sh: remove duplicate flags in NIX_CFLAGS_COMPILE
Date: Thu, 27 Oct 2022 15:33:50 +0000
Message-ID: <191724.c1293714132@nixpkgs.nixlore.dev>
In-Reply-To: <191724@nixpkgs.nixlore.dev>
References: <191724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191724#issuecomment-1293714132
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`strictDeps=0` causes packages to be processed with the "wrong" env hooks (wrong in the cross compilation sense) as a sledgehammer approach to dealing with incorrectly categorized deps. However running the same hooks from multiple compilers can bloat search paths by appending the same new element to them more than once.
