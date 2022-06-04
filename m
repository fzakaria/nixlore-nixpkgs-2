From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pythonImportsCheck` doesn't work with nonstandard `installPhase`
Date: Sat, 04 Jun 2022 19:41:48 +0000
Message-ID: <175227.c1146675209@nixpkgs.nixlore.dev>
In-Reply-To: <175227@nixpkgs.nixlore.dev>
References: <175227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175227#issuecomment-1146675209
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we actually need the duplicate code. `checkPhase` could modify `$PYTHONPATH` so we want to bring things back to a somewhat sane state before running `pythonImportsCheckPhase`.
I guess we could not prepend something to `$PYTHONPATH` but completely reset it before both phases, and share the code for that.
