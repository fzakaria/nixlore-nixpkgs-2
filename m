From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Mon, 12 Jan 2026 08:56:54 +0000
Message-ID: <216245.rc2681350848@nixpkgs.nixlore.dev>
In-Reply-To: <216245.rc2681312136@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.rc2681312136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r2681350848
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

In fact, I'd even put this info in `passthru`, and iterate the attrset `finalPackage.passthru.data` in the expression.
