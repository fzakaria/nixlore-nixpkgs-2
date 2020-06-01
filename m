From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qv2ray: Init at 2.6.3
Date: Mon, 01 Jun 2020 22:42:17 +0000
Message-ID: <89322.rc433527608@nixpkgs.nixlore.dev>
In-Reply-To: <89322.patch.7489594a0707@nixpkgs.nixlore.dev>
References: <89322@nixpkgs.nixlore.dev> <89322.patch.7489594a0707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89322#discussion_r433527608
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/qv2ray/default.nix b/pkgs/applications/networking/qv2ray/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  ];
> +
> +  preConfigure = ''
> +    export _QV2RAY_BUILD_INFO_="Qv2ray Nixpkgs"
> +    export _QV2RAY_BUILD_EXTRA_INFO_="(Nixpkgs build) nixpkgs"
> +  '';
> +
> +  enableParallelBuilding = true;

This is not required, nix figures this out automatically. As the nixpkgs manual states:
`Unless set to false, some build systems with good support for parallel building including cmake, meson, and qmake will set it to true.`
