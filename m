From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trellis: 2021.07.06 -> 2021-09-01
Date: Thu, 02 Sep 2021 15:15:06 +0000
Message-ID: <136476.rc701182539@nixpkgs.nixlore.dev>
In-Reply-To: <136476.patch.0b09ae015b2f@nixpkgs.nixlore.dev>
References: <136476@nixpkgs.nixlore.dev> <136476.patch.0b09ae015b2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136476#discussion_r701182539
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/fpga/trellis/default.nix b/pkgs/development/embedded/fpga/trellis/default.nix
> @@ -1,30 +1,27 @@
> [...]
> +  rev = "03e0070f263fbe31c247de61d259544722786210";
>    # git describe --tags
> -  realVersion = with lib; with builtins;
> -    "1.0-482-g${substring 0 7 (elemAt srcs 0).rev}";
> +  realVersion = "1.0-532-g${builtins.substring 0 7 rev}";
> +in stdenv.mkDerivation rec {
> +  pname = "trellis";
> +  version = "2021-09-01";

Don't change the version number format. Just keep the dots.
