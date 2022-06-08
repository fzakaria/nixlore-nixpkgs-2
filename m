From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: Allow user to override -target for clang
Date: Wed, 08 Jun 2022 21:35:01 +0000
Message-ID: <176152.c1150437695@nixpkgs.nixlore.dev>
In-Reply-To: <176152@nixpkgs.nixlore.dev>
References: <176152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176152#issuecomment-1150437695
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last thing from me, check out https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/bintools-wrapper/add-darwin-ldflags-before.sh from @thefloweringash. Perhaps we want to do the same thing for this? Then any compiler that doesn't need the stuff doesn't have the code in its wrapper.

I like that as a first step to modularizing the wrappers and prevent mass rebuilds in the future. (changing the Clang-only bits wouldn't cause a rebuild of things just using GCC.)
