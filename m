From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Tue, 13 Jan 2026 15:22:42 +0000
Message-ID: <216245.rc2686895053@nixpkgs.nixlore.dev>
In-Reply-To: <216245.patch.7a3e9ef2a175@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.patch.7a3e9ef2a175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r2686895053
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/howdy/package.nix b/pkgs/by-name/ho/howdy/package.nix
> @@ -0,0 +1,174 @@
> [...]
> +      }
> +    ) finalAttrs.finalPackage.passthru.dlibModelsHashes;
> +
> +    dlibModelsHashes = {
> +      dlib_face_recognition_resnet_model_v1 = "sha256-q7H2EEHkNEZYVc6Bwr1UboMNKLy+2NJ/++W7QIsRVTo=";
> +      mmod_human_face_detector = "sha256-256eQPCSwRjV6z5kOTWyFoOBcHk1WVFVQcVqK1DZ/IQ=";
> +      shape_predictor_5_face_landmarks = "sha256-bnh7vr9cnv23k/bNHwIyMMRBMwZgXyTymfEoaflapHI=";
> +    };

Make it even easier to just modify the list of python deps.

```suggestion
    };
    pythonDeps = [
      "dlib"
      "elevate"
      "face-recognition"
      "keyboard"
      "opencv4Full"
      "pycairo"
      "pygobject3"
    ];
    pythonEnv = python3.buildEnv.override {
      extraLibs = lib.getAttrs finalAttrs.finalPackage.passthru.pythonDeps python3.pkgs;
      makeWrapperArgs = ...;
    };
```
