From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rebar3 not bulding on mac M1 due to failed checks
Date: Tue, 13 Jul 2021 02:28:36 +0000
Message-ID: <130012.c878729173@nixpkgs.nixlore.dev>
In-Reply-To: <130012@nixpkgs.nixlore.dev>
References: <130012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130012#issuecomment-878729173
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Out of curiosity I tried to build R23.rebar3 with my darwin non M1 system, and the tests all passed. So I guess it is an M1 specific issue.

Regarding overriding the test attribute, I was thinking of something more "radical" like
inside the derivation itself have something like
`doCheck = ! ( stdenv.isDarwin && stdenv.isAarch64);`
If you are interested in making a PR like that, I think we can merge it relatively fast.

Regarding overriding particular attributes, I meant something a little complicated that would potentially require some work.
- Try to get a nix-shell like suggested here by jonringer https://discourse.nixos.org/t/debug-a-failed-derivation-with-breakpointhook-and-cntr/8669/2, add strace to it
- Build and install the binary.
- Check what files exactly are being "deleted" and failing. My hunch here is that in a lot of derivations you need to define specific temp directories or environment variable that the system relies on to know which file to delete when it talks about tmp. It might be just a matter of `tmpfile=$(mktemp)` or something like that before the checkPhase runs.

I'm not advising one way or another. 2 will take more time but can potentially result in more fixes related to M1.
1 will definitely be quicker, assuming that if it builds it's probably okay.

What you mention about the override not working is curious, it's not what I meant originally, but I would have assumed it would work. I've never had to override anything before.
