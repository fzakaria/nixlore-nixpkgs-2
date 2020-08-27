From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tensorflow v2 fails to build
Date: Thu, 27 Aug 2020 14:39:25 +0000
Message-ID: <90025.c681991424@nixpkgs.nixlore.dev>
In-Reply-To: <90025@nixpkgs.nixlore.dev>
References: <90025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90025#issuecomment-681991424
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem in the nixos-20.03 channel is indeed the protobuf version as indicated in your build log and also [here](https://github.com/NixOS/nixpkgs/blob/feff2fa6659799fe7439038b3eba453d62a16e69/pkgs/development/python-modules/tensorflow/2/default.nix#L342). Giving tensorflow a correct protobuf version fixes this at least for the nixos-20.03 branch. I am using an overlay for my project.
```nix
  self: super: {
    # Changes to Python 3.7 packages.
    python37 = super.python37.override {
      packageOverrides = python-self: python-super: {
        # Fixes for binary installation of tensorflow (wrong protobuf versions used).
        tensorflow-bin_2 =
          let
            protobuf = python-self.protobuf.override { protobuf = self.protobuf3_9; };
            grpcio = python-self.grpcio.override { inherit protobuf; };
            tensorflow-tensorboard = python-super.tensorflow-tensorboard_2.override {
              inherit protobuf grpcio;
            };
          in
            python-super.tensorflow-bin_2.override { inherit protobuf grpcio tensorflow-tensorboard; };

        # Fixes for installation from source of tensorflow.
        tensorflow-build_2 =
          let
            protobuf = python-self.protobuf.override { protobuf = self.protobuf3_9; };
            grpcio = python-self.grpcio.override { inherit protobuf; };
            tensorflow-tensorboard_2 = python-super.tensorflow-tensorboard_2.override {
              inherit protobuf grpcio;
            };
            /*
            The whole package set is passed to tensorflow, so again in the entire package set we
            need to override the protobuf version again. At least here we can apply the
            sledgehammer and override protobuf globally.
            */
            pkgs = self // { protobuf = self.protobuf3_9; };
          in
            python-super.tensorflow-build_2.override {
              inherit protobuf grpcio tensorflow-tensorboard_2 pkgs;
            };
      };
    };
  }
```
