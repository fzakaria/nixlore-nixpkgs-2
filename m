From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] openvswitch: add patch for CVE-2021-36980
Date: Tue, 24 Aug 2021 13:02:52 +0000
Message-ID: <134072.rc694828659@nixpkgs.nixlore.dev>
In-Reply-To: <134072.patch.61a9a2d6d7bf@nixpkgs.nixlore.dev>
References: <134072@nixpkgs.nixlore.dev> <134072.patch.61a9a2d6d7bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134072#discussion_r694828659
X-GitHub-Login: mweinelt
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

How did these become necessary on 2.14, but not on 2.15? Is it because you are running `./boot.sh`?
