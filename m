From: "hannesweisbach" <hannesweisbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KiCad: Create App Bundle with CMake fails on macOS CoreFoundation RPATH @rpath
Date: Mon, 21 Sep 2020 07:49:24 +0000
Message-ID: <98203.c695958382@nixpkgs.nixlore.dev>
In-Reply-To: <98203@nixpkgs.nixlore.dev>
References: <98203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98203#issuecomment-695958382
X-GitHub-Login: hannesweisbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Never heard of this. Also, changing RPATH is often done via recompilation anyway. 

I read it on some thread on the NixOS discourse.

>I think, changing `fontconfig` to refer to CoreFoundation by an absolute path would be fine thing to do.

I fixed fontconfig by adding CoreFoundation to buildInputs in #98379

> It might be easier to just not require bundle to be standalone.

I've created (what do you call them? "pure"?) version of gettext & curl without RPATH references to use for me locally.
I'll work on patching out the calls to `fixup_bundle` and see of the resulting package contains working executables.

While doing this I looked for libraries in my /nix/store with non-absolute RPATH references to CoreFoundation. Should I be fixing those (assuming they are not bootstrap-packages, like `curl` and `gettext`)?
