From: "jgarte" <jgarte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrade mint from 0.11.0 to 0.12.0
Date: Fri, 25 Jun 2021 17:50:23 +0000
Message-ID: <119348.c868733845@nixpkgs.nixlore.dev>
In-Reply-To: <119348@nixpkgs.nixlore.dev>
References: <119348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119348#issuecomment-868733845
X-GitHub-Login: jgarte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin I tried both your suggestions but now I get the following error:
```
error: assertion (((builtins).elem  format)  [ ("make") ("crystal") ("shards") ]) failed at /home/jgart/nixpkgs/pkgs/development/compilers/crystal/build-package.nix:18:1
```

This is what my generated shard.lock looks like:

```
version: 2.0
shards:
  admiral:
    git: https://github.com/jwaldrip/admiral.cr.git
    version: 1.11.4

  ameba:
    git: https://github.com/crystal-ameba/ameba.git
    version: 0.14.2

  baked_file_system:
    git: https://github.com/schovi/baked_file_system.git
    version: 0.10.0

  dotenv:
    git: https://github.com/gdotdesign/cr-dotenv.git
    version: 1.0.0

  exception_page:
    git: https://github.com/crystal-loot/exception_page.git
    version: 0.1.5

  kemal:
    git: https://github.com/kemalcr/kemal.git
    version: 1.0.0

  kilt:
    git: https://github.com/jeromegn/kilt.git
    version: 0.4.1

  markd:
    git: https://github.com/icyleaf/markd.git
    version: 0.4.0

  radix:
    git: https://github.com/luislavena/radix.git
    version: 0.4.1
```

This is what my default.nix looks like:

```
{ lib, fetchFromGitHub, crystal_1_0, openssl }:

let
  crystal = crystal_1_0;

in
crystal.buildCrystalPackage rec {
  version = "0.13.1";
  pname = "mint";

  src = fetchFromGitHub {
    owner = "mint-lang";
    repo = "mint";
    rev = version;
    sha256 = "1g72p13y0sy7fi4g93yq54150bmjmdz6ah1sxnb7r7fk6znamf3y";
  };

  postPatch = ''
    export HOME=$TMP
  '';

  format = "shards.nix";

  # Update with
  #   nix-shell -p crystal2nix --run crystal2nix
  # with mint's shard.lock file in the current directory
  shardsFile = ./shards.nix;

  buildInputs = [ openssl ];

  meta = with lib; {
    description = "A refreshing language for the front-end web";
    homepage = "https://mint-lang.com/";
    license = licenses.bsd3;
    maintainers = with maintainers; [ manveru ];
    platforms = [ "x86_64-linux" "i686-linux" "x86_64-darwin" ];
    broken = lib.versionOlder crystal.version "0.33";
  };
}
```

This is what my shards.nix looks like:

```
{
  admiral = {
    owner = "jwaldrip";
    repo = "admiral.cr";
    rev = "v1.11.4";
    sha256 = "1rpybhhzz892s2dp2kzbkkn1c8c7574275ql6amhbvc6ds5j3i46";
  };
  ameba = {
    owner = "crystal-ameba";
    repo = "ameba";
    rev = "v0.14.2";
    sha256 = "1l1q1icpzg1zvhfj8948w36j7ikaj7w816677zi29vi6y2d1dmf2";
  };
  baked_file_system = {
    owner = "schovi";
    repo = "baked_file_system";
    rev = "v0.10.0";
    sha256 = "10f25sby8ipps5c2jj4j2q30kscgv4g1s5nhdddmldhg9isj0jli";
  };
  dotenv = {
    owner = "gdotdesign";
    repo = "cr-dotenv";
    rev = "v1.0.0";
    sha256 = "00pdawysns1w1iqwh6j3shilpwh41ljz1chsqkacn6dj2yn21n0r";
  };
  exception_page = {
    owner = "crystal-loot";
    repo = "exception_page";
    rev = "v0.1.5";
    sha256 = "0nlph4rmavwsndf94hisdikh3qhhkyyh97cc39mvbqzrqrc6lbx3";
  };
  kemal = {
    owner = "kemalcr";
    repo = "kemal";
    rev = "v1.0.0";
    sha256 = "0yy6mkqyxlgdi6svj206iprw3njrxw61y2s2wwz78yz7j6sly1wf";
  };
  kilt = {
    owner = "jeromegn";
    repo = "kilt";
    rev = "v0.4.1";
    sha256 = "1bhmmk4djnysf2fr0020dakn1730a33xzi10c8lg1a343x77rm64";
  };
  markd = {
    owner = "icyleaf";
    repo = "markd";
    rev = "v0.4.0";
    sha256 = "0zi39ik7zqnidysafwn6icpr0gdb6z40v63bx5hablarpf2r9637";
  };
  radix = {
    owner = "luislavena";
    repo = "radix";
    rev = "v0.4.1";
    sha256 = "1l08cydkdidq9yyil1wl240hvk41iycv04jrg6nx5mkvzw4z1bzg";
  };
}
```

Anything else I might be doing wrong?
