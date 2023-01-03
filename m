From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Opencv4 tests and blas provider
Date: Tue, 03 Jan 2023 01:48:58 +0000
Message-ID: <208351.rc1060230282@nixpkgs.nixlore.dev>
In-Reply-To: <208351.patch.66efeba6775c@nixpkgs.nixlore.dev>
References: <208351@nixpkgs.nixlore.dev> <208351.patch.66efeba6775c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208351#discussion_r1060230282
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
> @@ -208,6 +216,43 @@ let
> [...]
> +    "imgcodecs"
> +    "imgproc"
> +    "objdetect"
> +    "photo"
> +    "stitching"
> +    "video"
> +  ] ++ lib.optionals (!stdenv.isAarch64 && enableGStreamer) [ "gapi" ];
> +  testRunner = if stdenv.isDarwin then "" else "${xvfb-run}/bin/xvfb-run -a ";

```suggestion
  testRunner = if stdenv.isDarwin then "" else "${lib.getExe xvfb-run} -a ";
```

also for other reviewers, testRunner is only used when build == host so no need to use buildPackages
