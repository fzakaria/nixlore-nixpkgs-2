From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vmpk: 0.5.1 -> 0.7.2
Date: Wed, 11 Nov 2020 11:14:04 +0000
Message-ID: <102521.rc521285989@nixpkgs.nixlore.dev>
In-Reply-To: <102521.patch.fd9f28c396f4@nixpkgs.nixlore.dev>
References: <102521@nixpkgs.nixlore.dev> <102521.patch.fd9f28c396f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102521#discussion_r521285989
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/vmpk/default.nix b/pkgs/applications/audio/vmpk/default.nix
> @@ -1,19 +1,28 @@
> [...]
> +    sha256 = "5oLrjQADg59Mxpb0CNLQAE574IOSYLDLJNaQ/9q2cMQ=";
>    };
>  
> -  nativeBuildInputs = [ cmake pkgconfig ];
> +  nativeBuildInputs = [ cmake pkg-config qttools ];
>  
> -  buildInputs = [ alsaLib libjack2 qt4 ];
> +  buildInputs = [

Please ignore CMake/pkg-config warnings and do not add static dependencies to buildInputs. ([Issue report](https://gitlab.kitware.com/cmake/cmake/-/issues/18158).) This seems OK:

    nativeBuildInputs = [ cmake docbook-xsl-nons pkg-config qttools ];
    buildInputs = [ drumstick qtx11extras ];
