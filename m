From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.prefect: init at 2.14.13
Date: Wed, 10 Jan 2024 22:50:28 +0000
Message-ID: <260496.c1885870620@nixpkgs.nixlore.dev>
In-Reply-To: <260496@nixpkgs.nixlore.dev>
References: <260496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260496#issuecomment-1885870620
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I discussed some with the nice folks on Matrix in the NixOS Python room.

The root problem is that `bin/prefect` just calls `site.addsitedir` with a fixed list of paths generated from the dependencies through whatever mechanism. So none of those get propagated to anything that it calls.

A quick fix for the server: `substituteInPlace src/prefect/cli/server.py --replace 'server_env = os.environ.copy()' 'server_env = os.environ.copy(); import sys; server_env["PYTHONPATH"] = ":".join(sys.path)'`. This should probably be extended to an actual .patch file, and applied to the other submodules of the CLI.

I'm also not sure what implications this has for the environment of a worker, maybe we should append to the PYTHONPATH in that case rather than setting it outright. I don't know enough about Prefect right now to be sure.

In any case, my eventual goal is to have my task functions immediately call back out to Nix and set up a more legit environment, so I don't care too much, just as long as it works.
