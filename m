From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.pytorchWithCuda: uses unsupported cudatoolkit 10.1
Date: Thu, 31 Mar 2022 20:00:56 +0000
Message-ID: <166403.c1085043682@nixpkgs.nixlore.dev>
In-Reply-To: <166403@nixpkgs.nixlore.dev>
References: <166403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166403#issuecomment-1085043682
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@freemagma 

sure, you just need to pass pytorch the right `cudatoolkit` and `cudnn`, for example:

```nix
pkgs.python3Packages.pytorch.override {
  cudatoolkit = pkgs.cudatoolkit_11_5;
  cudnn = pkgs.cudnn_8_3_cudatoolkit_11_5;
  magma = pkgs.magma.override { cudatoolkit = ...; };
}
```

You can ensure consistency, by overriding globally the `cudnn` and `cudatoolkit` attributes in an overlay
