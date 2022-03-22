From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildGoModule: vendoring doesn't copy C sources
Date: Tue, 22 Mar 2022 02:14:49 +0000
Message-ID: <89128.c1074638339@nixpkgs.nixlore.dev>
In-Reply-To: <89128@nixpkgs.nixlore.dev>
References: <89128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89128#issuecomment-1074638339
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked the commit log for @betawaffle's original workaround, and it was:
```
overrideModAttrs = (_: {
  postBuild = ''
   ${modvendor}/bin/modvendor -copy="**/*.c **/*.h **/*.proto" -v
  '';
});
```
(the full derivation was the following)

Original sqlc derivation
```nix
{ buildGoModule, fetchFromGitHub, lib, modvendor }:

buildGoModule rec {
  pname = "sqlc";
  version = "1.3.0";

  src = fetchFromGitHub {
    owner = "kyleconroy";
    repo = pname;
    rev = "v${version}";
    sha256 = "1cj73zjbb1clc8c0dk8gzhzfycch5c6qfgzixc19kcpcq16sifyl";
  };

  vendorSha256 = "1l0kshmml2qjfggfknadqwp991xfrhg1h569rblabccpni6y3l9x";

  subPackages = [ "cmd/${pname}" ];

  overrideModAttrs = (_: {
    postBuild = ''
      ${modvendor}/bin/modvendor -copy="**/*.c **/*.h **/*.proto" -v
    '';
  });

  meta = with lib; {
    description = "Generate type-safe Go from SQL";
    homepage = https://sqlc.dev;
    license = licenses.mit;
    platforms = platforms.linux ++ platforms.darwin;
  };
}
```
This was for an older version of sqlc, and also I think an older version of buildGoModule, so I kinda suspect it won't work anymore.

What we've got now is to just use `runVend = true`, which got everything to work (for our setup at least)

Current derivation
```nix
{ buildGoModule, fetchFromGitHub, lib }:

buildGoModule rec {
  pname = "sqlc";
  version = "1.12.0";

  src = fetchFromGitHub {
    owner = "kyleconroy";
    repo = pname;
    rev = "v${version}";
    sha256 = "sha256-YlOkjqkhN+4hL1+KJ0TuqcbQXJad/bHZclgpgFPr4to=";
  };

  runVend = true;
  vendorSha256 = "sha256-DUYuTvI7vErXMXJiIKB371v/uyZwjrImKyXXooB43GQ=";

  subPackages = [ "cmd/${pname}" ];

  meta = with lib; {
    description = "Generate type-safe Go from SQL";
    homepage = https://sqlc.dev;
    license = licenses.mit;
    platforms = platforms.linux ++ platforms.darwin;
  };
}
```
I think the `runVend = true;` solution to this is the recommended way to deal with this problem nowadays, and has some documentation indicating that, it just didn't exist yet when this issue was first filed.

Hopefully that helps, @eblechschmidt
