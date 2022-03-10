From: "heph2" <heph2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kafdrop: init at 3.29.0
Date: Thu, 10 Mar 2022 17:17:51 +0000
Message-ID: <162742.c1064305760@nixpkgs.nixlore.dev>
In-Reply-To: <162742@nixpkgs.nixlore.dev>
References: <162742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162742#issuecomment-1064305760
X-GitHub-Login: heph2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why don't you use the `buildMaven` function instead if two invocations? Additionally I think you should specify the jre version. Kafka needs v11.

The documentation around buildMaven is very poor... I tried with the double invocation and it works.
Now i tried using mvn2nix and buildMavan but fails:
```
with import <nixpkgs> {};
let jar = buildMaven ./project-info.json;
in stdenv.mkDerivation rec {
  buildInputs = [ makeWrapper ];
  pname = "kafdrop";
  version = "3.29.0";
  installPhase =''
    source $stdenv/setup
    mkdir -p $out/share/java $out/bin
    cp ${jar.build} $out/share/java/
    makeWrapper ${jre_headless}/bin/java $out/bin/${pname} \
        --add-flags "-jar $out/share/java/${jar.build}
                '';
}
```
Error:
```
error: cannot download common-6.1.4.pom from any mirror
error: builder for '/nix/store/m17vfylvi5l2cvgqijgxpmglsjmlv7pi-common-6.1.4.pom.drv' failed with exit code 1;
       last 7 log lines:
       >
       > trying https://packages.confluent.io/maven//io/confluent/common/6.1.4/common-6.1.4.pom
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download common-6.1.4.pom from any mirror
       For full logs, run 'nix log /nix/store/m17vfylvi5l2cvgqijgxpmglsjmlv7pi-common-6.1.4.pom.drv'.
error: 1 dependencies of derivation '/nix/store/7y2568hgqsg3y176nbzxwzpvr1xxxv07-build-maven-repository.sh.drv' failed to build
error: 1 dependencies of derivation '/nix/store/l58dafimhvqb530rag06vzdhq5dbil73-maven-repository.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yk1w4axccaspgzbhvg3fza5j4q3hsvwi-settings.xml.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1z8fq4y2yzp4dy1flhm2cxy2ahk80gf3-kafdrop-3.30.0-SNAPSHOT.jar.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cwdci5s0jncihbirlaz0r5fbay2m8c3y-kafdrop-3.29.0.drv' failed to build
```
