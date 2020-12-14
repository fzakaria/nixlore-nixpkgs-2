From: "stevana" <stevana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm-ce-20.2.0 -> 20.3.0 + darwin support.
Date: Mon, 14 Dec 2020 11:31:02 +0000
Message-ID: <105815.c744378939@nixpkgs.nixlore.dev>
In-Reply-To: <105815@nixpkgs.nixlore.dev>
References: <105815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105815#issuecomment-744378939
X-GitHub-Login: stevana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is my first nixpkgs PR, so I don't know what the right protocol is neither.

The fact that the same code can compile with version V of GraalVM and not compile on version V+1 is garbage.

I see two options:
  1. we update graalvm, babaska and clj-kondo in the same PR (ugly and probably not "the nixpkgs way" to do things);
  2. we need to make babaska and clj-kondo compile with both graalvm 20.2.0 and 20.3.0, then we can first upgrade the babahska and clj-kondo nix-packages, and then in a separate PR graalvm from 20.2.0 to 20.3.0 (this PR).

Both are ugly, but then so is GraalVM, so what can you do? :-)

My guess is that the first option is the least work for everybody involved, is it "allowed" from a nixpkgs PR perspective though? Or are there other options (assuming three dependent PRs is out of question)?
