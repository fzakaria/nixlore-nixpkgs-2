From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Java build: maven should patch automatically pre-built binaries
Date: Sat, 02 Jul 2022 21:17:41 +0000
Message-ID: <179953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179953
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When building a Java project with `maven`, some dependencies can pack pre-built binaries (I know, this is bad especially for cross-compilation, but I'm not the dev of these libs). Therefore, if the next steps of the compilation call these binaries, an error will occur about `Cannot run program "/build/source/blabla.exe": error=2, No such file or directory `.

Given how many people (especially in industry) care about Java, having simple tools to deal with these cases would be extremely appreciated.

The usual patching methods (`patchelf`) fails here as `maven` is responsible for downloading AND compiling, and it seems to do so in a kind of loop.

### Proposed solutions

It would be cool, somehow, to automatically patch the binaries (or provide an option to do so, potentially mentioning that it would break cross-compilation). I'm not an expert of maven, but I can imagine some generic dirty tricks, like hooking into the `curl`/`tar`/`whatever` to automatically patch the binaries every time a new source is downloading, or to rely on `buildFhsUserEnv`, but I like it less due to the complications it implies.

Another (complementary as it's not automatic) solution could also be to replace the binary with a copy of another binary packaged into Nixpkgs. This way we do preserve cross-compilation. This may be done, again, by hooking into `tar`/..., checking if some binaries specified by the user (based on their name of instance) are present, and if so we could replace them with the appropriate binary.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Compile this:
```
# This method is the simplest, but not the cleanest (download the whole maven dependency in one output)
# https://nixos.org/manual/nixpkgs/stable/#maven
{ stdenv, maven, lib, fetchFromGitHub }:
stdenv.mkDerivation rec {
  name = "quarkus-${version}";
  version = "2.10.1.Final";

  src = fetchFromGitHub {
    owner = "quarkusio";
    repo = "quarkus";
    rev = "${version}";
    sha256 = "sha256-OUxVkKFqAEwWQiwvVJfetHC0nEPARvYXpeu8bKSVu7M=";
  };

  buildInputs = [ maven ];

  buildPhase = ''
    export MAVEN_OPTS="-Xmx4g"
    mvn package -Dmaven.repo.local=$out -Dquickly # also tried with -Dmaven.test.skip=true -DskipTests
  '';
  
  # keep only *.{pom,jar,sha1,nbm} and delete all ephemeral files with lastModified timestamps inside
  installPhase = ''
    find $out -type f \
      -name \*.lastUpdated -or \
      -name resolver-status.properties -or \
      -name _remote.repositories \
      -delete
  '';

  # don't do any fixup
  dontFixup = true;
  outputHashAlgo = "sha256";
  outputHashMode = "recursive";
  # replace this with the correct SHA256
  outputHash = lib.fakeSha256;
}
```
### Notify maintainers

Pinging the people that edited the maven nix file, not sure who is an expert of java otherwise

@charles-dyfis-net @shlevy @volth @asymmetric @zimbatm

---
GitHub: https://github.com/NixOS/nixpkgs/issues/179953
