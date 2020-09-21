From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tensorflow v2 fails to build
Date: Mon, 21 Sep 2020 13:13:55 +0000
Message-ID: <90025.c696105742@nixpkgs.nixlore.dev>
In-Reply-To: <90025@nixpkgs.nixlore.dev>
References: <90025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90025#issuecomment-696105742
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mkg20001: correct, i am simply overriding protobuf to version 3.9 in the relevant places (protobuf python package, grpcio, tensorflow-tensorboard_2 and tensorflow-tensorboard). I think your patch misses the lines in `pkgs/development/python-modules/tensorflow/2/default.nix`, where protobuf is again taken from the `pkgs` attribute: [here](https://github.com/NixOS/nixpkgs/blob/773ef5ae78339db744b917c2b35d28812028bd8c/pkgs/development/python-modules/tensorflow/2/default.nix#L68) and [here](https://github.com/NixOS/nixpkgs/blob/773ef5ae78339db744b917c2b35d28812028bd8c/pkgs/development/python-modules/tensorflow/2/default.nix#L154). I have no idea why it is done like this, but i *suspect* this would cause trouble, as this would be mixing protobuf 3.7 and 3.9. This is why i am also applying the sledge-hammer method and say `pkgs = self // { protobuf = self.protobuf3_9; };` before passing this to tensorflow. 

Otherwise i would guess that this fixes the issues :) (although i also did not test due to the very long tensorflow build time).
