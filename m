From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkPythonDerivation: validate propagatedBuildInputs and buildInputs use a matching python
Date: Thu, 22 Apr 2021 16:35:06 +0000
Message-ID: <120220.c824998543@nixpkgs.nixlore.dev>
In-Reply-To: <120220@nixpkgs.nixlore.dev>
References: <120220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120220#issuecomment-824998543
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should this refuse to build?

In principle I should say yes, because this will lead to mistakes. A potential, but bad case, is where one wants to rely on `wrapPythonPrograms` to add applications of different interpreters in `propagatedBuildInputs` to `$PATH`. Note this wouldn't detect it because `pythonModule = false;`; adding all `propagatedBuildInputs` to `$PATH` but its how it is now and out of scope here.

> Should there be a way to turn it off for specific inputs?

Until someone reports a valid case where it is needed, I don't think we should.

> Should this check apply to other inputs?

This is sufficient I think. `nativeBuildInputs` can indeed contain 2 and 3 mixed. Other cross inputs I think we can ignore.
