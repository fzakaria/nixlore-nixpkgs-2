From: "bhoudebert" <bhoudebert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Using derrivation output as input Build
Date: Wed, 15 Feb 2023 20:21:36 +0000
Message-ID: <216517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216517
X-GitHub-Login: bhoudebert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use case (simplified but will do the job):

I am a project A, flakes, which has a derivation named `doc` which is generate a website.
As a result, I am using `nix build .#doc` and it generate in `result/documentation/...`: complete website so a lots of files over there.

In my project Omega, I generate also a website but I want to add as sub content all other website like project A. Later this is served by nginx no issue there.

So, loading the projectA as an input is okay, but I have no clue on how to access the content of the projectA doc.

So this is `working`, except that when reaching the question mark I do not know how to get whole files generates by projectA.

I tried, paths, srcs, inputs but the conundrum is that I am missing the magic commands to `copy/inject/whatever` the documentation content folder from projectA into the buildPhase of Omega project (similar to what I did with the dockerBuild of Omega Project)

Thanks in advance people!

```Nix
# In projectA flake
doc = pkgs.stdenv.mkDerivation {
  name = "projectA-doc";
  src = ./.;
  paths = [ projectA.packages.${system}.doc ];
  buildInputs = [ ... ];
  buildPhase = ''
    mkdir -p dist/documentation
    generate-docs dist/documentation
  '';
  installPhase = ''
    mkdir $out
    cp -R dist/* $out/
  '';
};
```

```Nix
# in Omega project flake
megaDoc = pkgs.stdenv.mkDerivation {
  name = "doc-portal";
  src = ./.;
  paths = [ projectA.packages.${system}.doc ];
  buildInputs = [ ... ];
  buildPhase = ''
    mkdir -p dist/documentation
    generate-docs dist/documentation
    mkdir -p dist/documentation/projectA
    ???? How to copy projectA content over here ????
  '';
  installPhase = ''
    mkdir $out
    cp -R dist/* $out/
  '';
};
```
Later on (following part is working as intented)

```Nix
containerImage = pkgs.dockerTools.buildImage {
  name = "my-mega-doc";
  tag = "latest";
  fromImage = nginxImage;
  copyToRoot = pkgs.buildEnv {
    name = "web-site-content";
    paths = [ megadoc ];
  };
  config = {
    Cmd = [
      "nginx" "-c" nginxConf
    ];
  };
};
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/216517
