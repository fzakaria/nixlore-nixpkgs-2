From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pianotrans: init at 1.0
Date: Fri, 11 Mar 2022 17:09:41 +0000
Message-ID: <163568.rc824911876@nixpkgs.nixlore.dev>
In-Reply-To: <163568.rc824708266@nixpkgs.nixlore.dev>
References: <163568@nixpkgs.nixlore.dev> <163568.rc824708266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163568#discussion_r824911876
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/piano-transcription-inference/default.nix b/pkgs/development/python-modules/piano-transcription-inference/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  postInstall = ''
> +    mkdir "$out/share"
> +    cp "${checkpoint}" "$out/share/checkpoint.pth"
> +  '';
> +
> +  # Project has no tests
> +  doCheck = false;

All these packages `torchlibrosa` `piano-transcription-inference` `pianotrans` work on all 4 platforms, tested using VMs.

The problem is `pytorch`(build from sources) and `pytorch-bin`(build from binaries) on nixpkgs are both incomplete.

`pytorch-bin` on nixpkgs lacks aarch64-linux, but pytorch upsteam does support aarch64-linux, see https://download.pytorch.org/whl/torch_stable.html

`pytorch` on nixpkgs marked as broken on darwin, I've tried to fix it, https://github.com/azuwis/nixpkgs/commit/17915c9feb0b46fd2cf44f11987d1d4a485932e6 tested on aarch64-darwin, built fine, but running program against it is much slower compared to `pytorch-bin`.

`pytorch` and `pytorch-bin` are interchangeable, how about we choose the right one for end user, in `pkgs/top-level/python-packages.nix`:
```
  pytorch-src = callPackage ../development/python-modules/pytorch {
    cudaSupport = pkgs.config.cudaSupport or false;
  };

  pytorch-bin = callPackage ../development/python-modules/pytorch/bin.nix { };

  pytorch = if stdenv.isDarwin then pytorch-bin else pytorch-src;
```
