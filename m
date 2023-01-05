From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell.compiler.ghcjs has broken
Date: Thu, 05 Jan 2023 15:00:31 +0000
Message-ID: <208812.c1372328360@nixpkgs.nixlore.dev>
In-Reply-To: <208812@nixpkgs.nixlore.dev>
References: <208812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208812#issuecomment-1372328360
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, this is kind of confusing for me because my understanding from reading the code is that this should only trigger that error message if either:

- The `foreign import` is marked `async` (which it is not)
- The JavaScript code destructures the result into two or more return values

(which is also what the error message says)

However, the line number from the error message doesn't quite match up with the source code I linked to, so there is a possible discrepancy.  Is there a way you could get the `Generator.hs` source code used to build the `ghc` that is building `ghcjs`?
