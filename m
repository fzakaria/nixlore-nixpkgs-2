From: "yihuang" <yihuang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `buildGoPackage` don't support multiple major version of a package
Date: Thu, 24 Sep 2020 08:50:37 +0000
Message-ID: <98604.c698210055@nixpkgs.nixlore.dev>
In-Reply-To: <98604@nixpkgs.nixlore.dev>
References: <98604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98604#issuecomment-698210055
X-GitHub-Login: yihuang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about use something like this to replace original fetch derivation when there's multiple major versions:
```nix
with import <nixpkgs> {};
let
  dep2src = dep:
  let
    main = pkgs.fetchgit {
      inherit (dep.fetch) url rev sha256;
    };
    majorVersions = map (v: {
      src = pkgs.fetchgit {
        inherit (v.fetch) url rev sha256;
      };
      inherit (v) majorVersion;
    }) dep.otherMajorVersions;
  in pkgs.stdenv.mkDerivation {
    inherit (main) name;
    unpackPhase = "true";
    unpackCmd = "cp -r $curSrc/* ./";
    buildPhase = ''
      unpackFile "${main}"
    '' + lib.flip lib.concatMapStrings majorVersions (drv: ''
      mkdir ./${drv.majorVersion}
      cd ./${drv.majorVersion}
      unpackFile "${drv.src}"
      cd ..
    '');
    installPhase =''
      mkdir $out
      cp -r ./* $out/
    '';
  };
in dep2src {
  goPackagePath = "github.com/cespare/xxhash";
  fetch = {
    type = "git";
    url = "https://github.com/cespare/xxhash";
    rev = "v1.1.0";
    sha256 = "1qyzlcdcayavfazvi03izx83fvip8h36kis44zr2sg7xf6sx6l4x";
  };
  otherMajorVersions = [
    {
      majorVersion = "v2";
      fetch = {
        type = "git";
        url = "https://github.com/cespare/xxhash";
        rev = "v2.1.1";
        sha256 = "0rl5rs8546zj1vzggv38w93wx0b5dvav7yy5hzxa8kw7iikv1cgr";
      };
    }
  ];
}
```
