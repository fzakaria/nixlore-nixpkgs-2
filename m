From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker-tools.buildImage contents attribute is assumed to be a string
Date: Mon, 27 Jun 2022 20:12:37 +0000
Message-ID: <179371.c1167834927@nixpkgs.nixlore.dev>
In-Reply-To: <179371@nixpkgs.nixlore.dev>
References: <179371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179371#issuecomment-1167834927
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's weird, it works for me.
```console
$ cat image.nix
with import <nixpkgs> { };
let
  l1 = pkgs.dockerTools.buildImage {
    name = "l1";
    tag = "latest";
    extraCommands = ''
      mkdir -p tmp
      echo layer1 > tmp/layer1
      echo layer1 > tmp/layer2
      echo layer1 > tmp/layer3
    '';
  };
  l2 = pkgs.dockerTools.buildImage {
    name = "l2";
    fromImage = l1;
    tag = "latest";
    extraCommands = ''
      mkdir -p tmp
      echo layer2 > tmp/layer2
      echo layer2 > tmp/layer3
    '';
  };
in
pkgs.dockerTools.buildImage {
  name = "l3";
  fromImage = l2;
  tag = "latest";
  contents = [ pkgs.coreutils ];
  extraCommands = ''
    echo "busting cache.nixos.org"
    mkdir -p tmp
    echo layer3 > tmp/layer3
  '';
}
$ nix-build image.nix
/nix/store/lj2ix7mp5k5ci660fmx423r1cnkv0247-docker-image-l3.tar.gz
```
