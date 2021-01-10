From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tensorflow_2: 2.3.2 -> 2.4.0
Date: Sun, 10 Jan 2021 11:15:54 +0000
Message-ID: <108923.rc554551765@nixpkgs.nixlore.dev>
In-Reply-To: <108923.rc554539944@nixpkgs.nixlore.dev>
References: <108923@nixpkgs.nixlore.dev> <108923.rc554539944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108923#discussion_r554551765
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -135,18 +135,17 @@ let
> [...]
> +      boringssl
>        jsoncpp
> -      pkgs.protobuf
>        curl
> +      pybind11
>        snappy
> -      flatbuffers
> +      pkgs.flatbuffers

Note that we need both "core" and "python" flatbuffers so we cannot just inherit "flatbuffers". Changed the names to "flatbuffers-core" and "flatbuffers-python", LMK if you prefer it done differently.
