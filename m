From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] openvswitch: add patch for CVE-2021-36980
Date: Tue, 24 Aug 2021 17:45:20 +0000
Message-ID: <134072.rc695069755@nixpkgs.nixlore.dev>
In-Reply-To: <134072.rc694828230@nixpkgs.nixlore.dev>
References: <134072@nixpkgs.nixlore.dev> <134072.rc694828230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134072#discussion_r695069755
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/openvswitch/default.nix b/pkgs/os-specific/linux/openvswitch/default.nix
> @@ -16,9 +16,22 @@ in stdenv.mkDerivation rec {
> [...]
> +      sha256 = "1iyaqkiwijl2djjvnnvykh95qlzgvn9hmpszrwzmhwvik5m7b6g6";
> +      # we don't run the tests, and the binary example missing from the patch
> +      # file upsets the build process
> +      excludes = [ "tests/*" ];
> +    })
> +  ];
> +
> +  preConfigure = "./boot.sh";

Both seem to work but I just chose to use this one because it seemed more official.
