From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] EXPERIMENTAL: replace bash with oil
Date: Tue, 22 Jun 2021 00:44:11 +0000
Message-ID: <105233.c865438660@nixpkgs.nixlore.dev>
In-Reply-To: <105233@nixpkgs.nixlore.dev>
References: <105233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105233#issuecomment-865438660
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm giving this another go.
Here are things that could be interesting.
- I'm using shellcheck to fix some lints https://www.shellcheck.net/
- You definitely want to turn on debugging statements for the shell. There is a special NIX_DEBUG var, but I haven't found how to use it. a simple `env NIX_DEBUG=10 nix-build -A perl` does not work. What I do instead is use this as the line of osh execution `    exec ${oil}/bin/osh -x -O strict:all "\$@"`. -x to turn on debugging. I'm trying strict:all to see if more "bugs" wouldn't appear.
- My rationale so far.
    - Split this into 2 parts, the first part will just a bunch of fixes to .sh files. Those fixes would consist of a mix of shellcheck lints and some things that are necessary to run osh. If we include shellcheck lints, perhaps people would be less reticent in including some of the things that are only needed to make osh run. For example removing the `-i` flag on defining a variable. It definitely makes the intent less clear, so I'm thinking people might object to this.

`nix-build -A bash` does indeed work with no problems.
`nix-build -A perl` fails on stage 3. I am trying something else before I post the error. Every build takes about 2 hours on machine.
The next failure is related to a problematic reference on burning oil. The stdenv stages allowedRequisites attribute need to be modified I think.
I'm going to open a separate PR, I hope it will be clearer.
