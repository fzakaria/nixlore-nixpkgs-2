From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMavenPackage: refactor
Date: Tue, 10 Oct 2023 17:08:52 +0000
Message-ID: <246393.c1755890456@nixpkgs.nixlore.dev>
In-Reply-To: <246393@nixpkgs.nixlore.dev>
References: <246393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246393#issuecomment-1755890456
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to use `preBuild` in a custom Maven project:
```nix
(pkgs.maven.override { jdk = pkgs.openjdk8; }).buildMavenPackage {
      pname = "leos-core";
      version = "1.0.0";

      src = ./.;

      preBuild = ''
        substituteInPlace modules/js/pom.xml \
          --replace '<executable>npm</executable>' '<executable>${nodejs}/bin/npm</executable>' \
          --replace '<executable>node</executable>' '<executable>${nodejs}/bin/node</executable>'
        substituteInPlace modules/ui-angular/pom.xml \
          --replace '<goal>yarn</goal>' '<goal>${nodejs}/bin/yarn</goal>'
      '';

      mvnHash = "";
      mvnParameters = "-DskipTests";

      nativeBuildInputs = with pkgs; [
        makeWrapper
      ];

      meta = {};
    };
```
But the `preBuild` hook is never triggered. The only way to get it working is by doing:
```diff
diff --git i/pkgs/development/tools/build-managers/apache-maven/build-package.nix w/pkgs/development/tools/build-managers/apache-maven/build-package.nix
index e069b5a4daaa..3e3314e93241 100644
--- i/pkgs/development/tools/build-managers/apache-maven/build-package.nix
+++ w/pkgs/development/tools/build-managers/apache-maven/build-package.nix
@@ -21,7 +21,7 @@
 # created to allow using maven packages in the same style as rust
 
 let
-  fetchedMavenDeps = stdenv.mkDerivation ({
+  fetchedMavenDeps = stdenv.mkDerivation (args // {
     name = "${pname}-${version}-maven-deps";
     inherit src sourceRoot patches;
 ```
Am I doing something wrong here?
