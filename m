From: "nick-l-o3de" <nick-l-o3de@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: o3de
Date: Fri, 10 Jan 2025 18:30:10 +0000
Message-ID: <255307.c2583510207@nixpkgs.nixlore.dev>
In-Reply-To: <255307@nixpkgs.nixlore.dev>
References: <255307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255307#issuecomment-2583510207
X-GitHub-Login: nick-l-o3de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hope someone can pick this up.  The "source" for all these 3p packages are hosted in https://github.com/o3de/3p-package-source/ and you'll  find that most of them consist of just a standard build script that downloads the original source code from wherever it lives, and patches it with a patch thats also present there, then builds it with specific flags.  Most builds are completely normal.  The only really complicated ones are python and Qt.

On the other hand, the package system on the O3DE side is fairly lenient - it only goes to download packages if the target is missing.  So for example, if the OS provides one of those packages, a nix-specific CMAke script could go import those package targets before invoking the rest of the O3DE build scripts, and would use those instead.

In other words, 3rdPartyPackages.cmake will only attempt to download packages if they are not defined at the time someone actually declares a dependency on them.  If `3rdParty::Foo` already exists (becuase a CMake script `aliased` it with `Foo` from the system), it will use that instead.
