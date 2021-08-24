From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] openvswitch: add patch for CVE-2021-36980
Date: Tue, 24 Aug 2021 17:45:23 +0000
Message-ID: <134072.rc695069791@nixpkgs.nixlore.dev>
In-Reply-To: <134072.rc694828659@nixpkgs.nixlore.dev>
References: <134072@nixpkgs.nixlore.dev> <134072.rc694828659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134072#discussion_r695069791
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/openvswitch/default.nix b/pkgs/os-specific/linux/openvswitch/default.nix
> @@ -16,9 +16,22 @@ in stdenv.mkDerivation rec {
> [...]
> +  ];
> +
> +  preConfigure = "./boot.sh";
> +
>    kernel = optional (_kernel != null) _kernel.dev;
>  
> -  nativeBuildInputs = [ pkg-config makeWrapper ];
> +  nativeBuildInputs = [ pkg-config makeWrapper autoconf automake libtool ];

Yes, this is because patching triggers the need for a reconf.
