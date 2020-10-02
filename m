From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Isabelle fails to build image with HOL-Library
Date: Fri, 02 Oct 2020 22:37:10 +0000
Message-ID: <99399.c702986383@nixpkgs.nixlore.dev>
In-Reply-To: <99399@nixpkgs.nixlore.dev>
References: <99399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99399#issuecomment-702986383
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some discussion on the Isabelle channel:

I was told:
```
Z3 is (presumably) not broken. But Isabelle relies on Z3 in a non-forward compatible way because it parses the actual proofs Z3 generates; when new proof methods are used, that will break Isabelle's use.
Unfortunately I don't know to what extent that is true of the other dependencies. All the SMT solvers are suspect, at least.
```
- [ ] I think this means we should leave a comment in the Isabelle expression about this, as well as possibly split out an attribute for the z3 version Isabelle needs, as well as leaving a note on that too?

NieDzejkob originally tried to transplant the z3 nix expression from a different nixpkgs version as opposed to fetching the nixpkgs commit and importing from it, hopefully the latter will work better, and can be used successfully when overriding the isabelle expression.
