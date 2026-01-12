From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Mon, 12 Jan 2026 08:44:56 +0000
Message-ID: <216245.rc2681312136@nixpkgs.nixlore.dev>
In-Reply-To: <216245.patch.7a3e9ef2a175@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.patch.7a3e9ef2a175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r2681312136
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/howdy/package.nix b/pkgs/by-name/ho/howdy/package.nix
> @@ -0,0 +1,157 @@
> [...]
> +        url = "${baseurl}/mmod_human_face_detector.dat.bz2";
> +        hash = "sha256-256eQPCSwRjV6z5kOTWyFoOBcHk1WVFVQcVqK1DZ/IQ=";
> +      };
> +      "shape_predictor_5_face_landmarks.dat" = fetchurl {
> +        url = "${baseurl}/shape_predictor_5_face_landmarks.dat.bz2";
> +        hash = "sha256-bnh7vr9cnv23k/bNHwIyMMRBMwZgXyTymfEoaflapHI=";
> +      };
> +    };

You should be able to generate this with a more concise attrset input (untested, and hashes probably should change if you use `name` argument to `fetchurl`):

```nix
data = lib.mapAttrs (name: hash: fetchurl {
  name = "howdy-${name}.dat";
  url = "https://github.com/davisking/dlib-models/raw/daf943f7819a3dda8aec4276754ef918dc26491f/${name}.dat.bz2"
  inherit hash;
} {
  mmod_human_face_detector = "sha256-...";
  shape_predictor_5_face_landmarks = "sha256-...";
  # ...
}

Where notice that the `.dat` suffix in the attribute names doesn't help much and it reduces readability - you can add it later when you copy these files.
