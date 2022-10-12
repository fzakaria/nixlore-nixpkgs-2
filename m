From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] patchRcPath hooks: init and apply to package `root`
Date: Wed, 12 Oct 2022 08:14:21 +0000
Message-ID: <195359.c1275768885@nixpkgs.nixlore.dev>
In-Reply-To: <195359@nixpkgs.nixlore.dev>
References: <195359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195359#issuecomment-1275768885
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the ambigualty.

This PR introduce tools to patch the shell scripts that is meant to be sourced _by the software users_. The typical use case is to patch the "activation scripts" (scripts that acts like the bin/activate script of a Python virtual environment that alters `PATH` and some other environment variables to make the specified version of program available in this session).

Possible reasons a software would ship with such activation scripts:
1.  It requires some environment variable to be changed to work.
2.  It is typically not installed globally, either because it is not available for some mainstream package managers like apt, or because users would like to use it in a per-project basis.

One such software is CERN ROOT, a data analysis framework. It comes with `thisroot.sh`, `thisroot.csh`, `thisroot.fish`, etc. in its `$out/bin/` for users to source.

The reason not to just insert a line `export PATH=/nix/store/xxxxxx-foo-0.0.0/bin:$PATH` in the beginning is because it will also go into the session when sourced by the user. These tools also add lines of commands to the bottom to clear up the inserted part of `PATH`.

I'll need to find an way to elaborate it a bit. (I'm not a native English speaker.)
