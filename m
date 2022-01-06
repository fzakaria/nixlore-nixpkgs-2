From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: 0.3.42 -> 0.3.43
Date: Thu, 06 Jan 2022 22:25:41 +0000
Message-ID: <153658.rc779907254@nixpkgs.nixlore.dev>
In-Reply-To: <153658.rc779902489@nixpkgs.nixlore.dev>
References: <153658@nixpkgs.nixlore.dev> <153658.rc779902489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153658#discussion_r779907254
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcamera/default.nix b/pkgs/development/libraries/libcamera/default.nix
> @@ -65,7 +81,11 @@ stdenv.mkDerivation {
>      openssl
>    ];
>  
> -  mesonFlags = [ "-Dv4l2=true" "-Dqcam=disabled" ];
> +  mesonFlags = [
> +    "-Dv4l2=${mesonBool true}"

Future proofing mostly (for making the features accessible as parameters to the derivation), and to make the types of the options more explicit.
