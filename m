From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cudaPackages: point nvcc at a compatible -ccbin
Date: Thu, 02 Mar 2023 12:52:20 +0000
Message-ID: <218265.rc1123051178@nixpkgs.nixlore.dev>
In-Reply-To: <218265.patch.5f4bdbe6c387@nixpkgs.nixlore.dev>
References: <218265@nixpkgs.nixlore.dev> <218265.patch.5f4bdbe6c387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218265#discussion_r1123051178
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -209,12 +230,13 @@ let
> [...]
> +      # Necessary to fix the "`GLIBCXX_3.4.30' not found" error
> +      (icu.override { inherit stdenv; })
>        jsoncpp
>        libjpeg_turbo
>        libpng
>        lmdb-core
> -      pybind11
> +      (pybind11.overridePythonAttrs (_: { inherit stdenv; }))

May be unnecessary, didn't test
