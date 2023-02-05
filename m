From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildYarnPackage: init
Date: Sun, 05 Feb 2023 23:51:24 +0000
Message-ID: <210814.c1418301043@nixpkgs.nixlore.dev>
In-Reply-To: <210814@nixpkgs.nixlore.dev>
References: <210814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210814#issuecomment-1418301043
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure how helpful/relevant this is, but i ran into this issue while playing around with this PR:
 
```nix
{ lib
, stdenv
, buildYarnPackage
, fetchFromGitHub
, pkgs
}:

buildYarnPackage rec {
  pname = "hydrogen-web";
  version = "0.3.6";

  src = fetchFromGitHub {
    owner = "vector-im";
    repo = "hydrogen-web";
    rev = "refs/tags/v${version}";
    hash = "sha256-pWYIXzObuTMpSW0UsbaO9CSOu0tN96wj8XXvglxCZrI=";
  };

  yarnDepsHash = "sha256-+KcMLjM9q/RHgV3XhFAH/tGSZ3xpHJ08JHS1L09o1MY=";

  preInstall = ''
    set -x # debug
  '';
}
```

results in 

``` 
++ npm prune --omit dev --no-save
npm WARN ERESOLVE overriding peer dependency[0m Completed in 70
npm WARN While resolving: typeson@5.18.2
npm WARN Found: core-js-bundle@undefined
npm WARN node_modules/core-js-bundle
npm WARN 
npm WARN Could not resolve dependency:
npm WARN peer core-js-bundle@"^3.6.4" from typeson@5.18.2
npm WARN node_modules/typeson
npm WARN   typeson@"^5.8.2" from realistic-structured-clone@2.0.2
npm WARN   node_modules/realistic-structured-clone
npm ERR! code EAI_AGAIN
npm ERR! syscall getaddrinfo
npm ERR! errno EAI_AGAIN
npm ERR! request to https://gitlab.matrix.org/api/v4/projects/27/packages/npm/@matrix-org/olm/-/@matrix-org/olm-3.2.8.tgz failed, reason: getaddrinfo EAI_AGAIN gitlab.matrix.org
``` 

which likely came from [here](https://github.com/NixOS/nixpkgs/blob/b889893300525688c08ff43446f823bc032e798c/pkgs/build-support/node/hooks/npm-install-hook.sh#L30).

The url in question has been downloaded into `yarnDeps`, but `node prune` seems to not be aware of this. Why it even has to download stuff is beyond me.
