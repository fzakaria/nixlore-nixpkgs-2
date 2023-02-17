From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot: fix NIX_* environment propagations to scons
Date: Fri, 17 Feb 2023 21:49:07 +0000
Message-ID: <213030.c1435314725@nixpkgs.nixlore.dev>
In-Reply-To: <213030@nixpkgs.nixlore.dev>
References: <213030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213030#issuecomment-1435314725
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't believe that patch strips any environment variables that weren't already stripped by the SCons script.  See [this comment](https://github.com/NixOS/nixpkgs/pull/177578#discussion_r1110392620) for an explanation of the patch.  If anything, if SCons' `Environment` were now somehow responsible for adding good environment variables to `PATH`, `PKG_CONFIG_PATH`, or `TERM`, it would block that from happening — but it doesn't touch any other variables.

In current nixpkgs, I think Godot will probably build successfully without this patch in most environments — but the default behaviour here breaks hermeticity, so it will depend on the host system and the presence/absence of sandboxing.   This is masked by the behaviour of cc-wrapper in environments with `NIX_ENFORCE_PURITY` set, which will quietly strip some impure paths from the link stage of the build — but will not fix any other impurities the use of global paths may introduce into the build up to that point.
