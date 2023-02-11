From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.defaultPkgConfigPackages: Test `meta.pkgConfigModules`
Date: Sat, 11 Feb 2023 15:07:34 +0000
Message-ID: <215198.c1426794316@nixpkgs.nixlore.dev>
In-Reply-To: <215198@nixpkgs.nixlore.dev>
References: <215198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215198#issuecomment-1426794316
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a useful sed script
```sed
s/ \}:$/\n, testers\n}:/
s/^\}:$/, testers\n}:/
s/(stdenv.mkDerivation) (rec )?\{/\1 (finalAttrs: {/
/^  meta = (with lib; )?\{/i \ \ passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;\n
/^    platforms =/i \ \ \ \ pkgConfigModules = [ ];
s/^\}$/})/
```
