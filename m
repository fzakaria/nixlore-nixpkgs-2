From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv.mkDerivation: add checkInputs to buildInputs
Date: Sat, 26 Feb 2022 15:36:31 +0000
Message-ID: <161575.c1052213405@nixpkgs.nixlore.dev>
In-Reply-To: <161575@nixpkgs.nixlore.dev>
References: <161575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161575#issuecomment-1052213405
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, interesting. It feels like this makes sense, OTOH I'd say that, if a dependency becomes part of the closure (which I generally deem likely if in buildInputs), it should just _be_ a buildInput, rather than a checkInput.

But maybe I'm overlooking cases where that isn't the case. In general, it's a bit annoying that the *buildInputs can't be better separated from the checkInputs, but that's kind of inevitable with how build systems work.

I feel it may be an improvement to add the checkInputs to disallowedReferences, but that's a whole different discussion. In that case, one is forced to put dependencies in the proper place. It has it's cons too though.
