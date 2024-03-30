From: "Tillerino" <Tillerino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: mvnd - The Maven Daemon
Date: Sat, 30 Mar 2024 12:02:46 +0000
Message-ID: <135907.c2028028340@nixpkgs.nixlore.dev>
In-Reply-To: <135907@nixpkgs.nixlore.dev>
References: <135907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135907#issuecomment-2028028340
X-GitHub-Login: Tillerino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I messed around with this a bit and came up with this abomination which works for me.
I don't think this is at the level that you would want to ship, though.

A nice thing is the maven build is so complete that it builds the entire distributable. It's located in `dist-m39/target/maven-mvnd-1.0-m8-m39-linux-amd64`. (m8 is the Milestone 8 of mvnd, m39 means Maven 3.9). From here, it's pretty easy to package.

I was fighting with fetching the dependencies, though. We need to `buildOffline`, since the `deps` derivation does not have access to `graalvm-ce` and the native image step cannot be skipped without also skipping it in the actual derivation. At the same time, the plugins have a lot of dependencies that are not caught by `go-offline`. You can see a lot of `manualMvnArtifacts` here, which would never work out with automated updates.

So to add this to nixpkgs, you'd have to figure out something better, I guess. But if you just want a quick-and-dirty local solution, you can use the following:

```nix
{ fetchFromGitHub, maven, graalvmCEPackages }:

maven.buildMavenPackage rec {
  pname = "mvnd";
  version = "1.0-m8";

  src = fetchFromGitHub {
    owner = "apache";
    repo = "maven-mvnd";
    rev = "${version}";
    hash = "sha256-tC1nN81aimfA0CWQAU6J/QEXO2mmSQln+dkiB2jyqfI=";
  };

  mvnHash = "sha256-duqKRgU8ubcIxYskHxZMv7sE+h3l5VgMvdIDsNu44Io=";

  buildOffline = true;
  mvnDepsParameters = "-B -Pnative";
  manualMvnArtifacts = [
    "org.codehaus.mojo:extra-enforcer-rules:1.7.0"
    "org.apache.groovy:groovy-all:4.0.13:pom"
    "org.apache.maven.shared:maven-shared-resources:5"
    "org.apache.apache.resources:apache-jar-resource-bundle:1.5"
    "org.apache.maven:maven-slf4j-wrapper:4.0.0-alpha-8:jar:sources"
    "org.slf4j:slf4j-simple:1.7.36:jar:sources"
    "com.thoughtworks.xstream:xstream:1.4.20"
    "org.apache.maven:apache-maven:3.9.5:tar.gz:bin"
    "org.apache.maven:apache-maven:4.0.0-alpha-8:tar.gz:bin"
  ];

  mvnParameters = "-B -Pnative -DskipTests=true -Dmaven.buildNumber.skip=true -Drat.skip=true -Denforcer.skip=true -Dspotless.skip=true";

  nativeBuildInputs = [ graalvmCEPackages.graalvm-ce ];

  installPhase = ''
    mkdir -p $out/mvnd
    mkdir -p $out/bin
    cp -r dist-m39/target/maven-mvnd-1.0-m8-m39-linux-amd64/. $out/mvnd
    ln -s $out/mvnd/bin/mvnd $out/bin/mvnd

    runHook postInstall
  '';
}
```
