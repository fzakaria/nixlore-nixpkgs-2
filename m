From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv.mkDerivation: add checkInputs to buildInputs
Date: Sat, 26 Feb 2022 15:50:45 +0000
Message-ID: <161575.c1052230714@nixpkgs.nixlore.dev>
In-Reply-To: <161575@nixpkgs.nixlore.dev>
References: <161575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161575#issuecomment-1052230714
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, interesting. It feels like this makes sense, OTOH I'd say that, if a dependency becomes part of the closure (which I generally deem likely if in buildInputs), it should just be a buildInput, rather than a checkInput.

Yes the example is not credible but minimal. Actual use cases are for ocaml derivations: it is common to require additional deps to like oUnit2 build the executables that test the lib. These are needed to build executables which will not be installed, and thus are not runtime dependencies.

Actual affected package: ocamlPackages.batteries https://github.com/NixOS/nixpkgs/pull/161344/files#diff-9b5b534f3d86a94e6b3b2a85dc60f09f76cf592b24850a7f291cc1f700cedba2

> I feel it may be an improvement to add the checkInputs to disallowedReferences, but that's a whole different discussion. In that case, one is forced to put dependencies in the proper place. It has it's cons too though.

Yes, it can make sense. Also nativeBuildInputs maybe ? But yes it's for a different discussion.
