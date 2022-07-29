From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tpm2-pytss: propagate setuptools-scm, fixes build of tpm2-pkcs11
Date: Fri, 29 Jul 2022 21:08:51 +0000
Message-ID: <183798.c1199946843@nixpkgs.nixlore.dev>
In-Reply-To: <183798@nixpkgs.nixlore.dev>
References: <183798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183798#issuecomment-1199946843
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Propagate setuptools-scm: I'm not sure if this is the correct fix, but adding to propagatedBuildInputs fixes the build of tpm2-pkcs11 that depends on tpm2-pytss

Almost never the the correct place. Usually `nativeBuildInputs`. If this fixes a transitive dependency, then that one may need `setuptools-scm` in `nativeBuildInputs` itself.
