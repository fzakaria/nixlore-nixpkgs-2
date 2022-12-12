From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dataexplorer: 3.6.2 -> 3.7.3
Date: Mon, 12 Dec 2022 10:41:07 +0000
Message-ID: <203304.rc1045662891@nixpkgs.nixlore.dev>
In-Reply-To: <203304.patch.4cbba917e0df@nixpkgs.nixlore.dev>
References: <203304@nixpkgs.nixlore.dev> <203304.patch.4cbba917e0df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203304#discussion_r1045662891
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/dataexplorer/default.nix b/pkgs/applications/science/electronics/dataexplorer/default.nix
> @@ -63,5 +63,6 @@ stdenv.mkDerivation rec {
>        binaryNativeCode  # contains RXTXcomm (JNI library with *.so files)
>        binaryBytecode    # contains thirdparty jar files, e.g. javax.json, org.glassfish.json
>      ];
> +    broken = stdenv.hostPlatform.system != "x86_64-linux";

If this only works on x86_64-linux then we should adopt platforms
