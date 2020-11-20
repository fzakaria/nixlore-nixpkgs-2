From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell builds do not always build/source test dependencies
Date: Fri, 20 Nov 2020 12:56:27 +0000
Message-ID: <104349.c731154475@nixpkgs.nixlore.dev>
In-Reply-To: <104349@nixpkgs.nixlore.dev>
References: <104349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104349#issuecomment-731154475
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

defaulting these to `true` does feel slightly weird because: the action we want to tell `mkDerivation` isn't "enable the tests and benchmarks" but instead "make sure you include every dependency I give you". Setting `doCheck` and `doBench` to `true` accomplishes this, but only because of the indirect action.

Perhaps an alternative would be to, after zipping the attrs, just pile all the dependencies together in `buildDepends`? (Again it's not quite the right thing to do though, but maybe a little better?)
