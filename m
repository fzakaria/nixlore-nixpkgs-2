From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkYarnPackage/mkYarnModules has no documentation
Date: Wed, 19 Aug 2020 22:40:31 +0000
Message-ID: <95821.c676785024@nixpkgs.nixlore.dev>
In-Reply-To: <95821@nixpkgs.nixlore.dev>
References: <95821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95821#issuecomment-676785024
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used it like this and it looks good, but i'm not sure.

```
{ buildGoModule, mkYarnPackage, fetchFromGitHub, lib, tree }:

let
  version = "0.90.63";

  src = fetchFromGitHub {
    owner = "statping";
    repo = "statping";
    rev = "v${version}";
    sha256 = "01cvl7xg8xfdqn5yvnllcg7ippdch9yi60vnvhlxam4dpfqvc1xi";
  };

  frontend = mkYarnPackage {
    name = "statping-frontend";
    src = "${src}/frontend";
    packageJSON = "${src}/frontend/package.json";
    yarnLock = "${src}/frontend/yarn.lock";
    #yarnNix = ./yarndeps.nix;
  };
in buildGoModule rec {
...
```

`${tree}/bin/tree -L 4 ${frontend}`
https://gist.github.com/davidak/8d5642c7d21385b58cd911d90a771bd5
