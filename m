From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Avoid hardcoding toolchains in build tools / compilers
Date: Fri, 02 Sep 2022 14:40:31 +0000
Message-ID: <185742.c1235585664@nixpkgs.nixlore.dev>
In-Reply-To: <185742@nixpkgs.nixlore.dev>
References: <185742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185742#issuecomment-1235585664
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that's what I have in mind. When using those binaries within nix we could either:
1. Wrap the tools with wrapper that provide the appropriate default configuration either through environment variables or command line flags. For example the wrapper could set `CC` etc if it isn't set.
2. Pass the appropriate default configuration via the functions you'd normally use in nixpkgs. For example `bazel` would not be very usable from within nixpkgs, but `buildBazelPackage` would take care of calling `bazel` in the right way.
