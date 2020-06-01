From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qv2ray: Init at 2.6.3
Date: Mon, 01 Jun 2020 18:11:17 +0000
Message-ID: <89322.rc433402713@nixpkgs.nixlore.dev>
In-Reply-To: <89322.patch.7489594a0707@nixpkgs.nixlore.dev>
References: <89322@nixpkgs.nixlore.dev> <89322.patch.7489594a0707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89322#discussion_r433402713
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/qv2ray/default.nix b/pkgs/applications/networking/qv2ray/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    "-DCMAKE_BUILD_TYPE=Release"
> +    "-DQV2RAY_DISABLE_AUTO_UPDATE=on"
> +    "-DQV2RAY_TRANSLATION_PATH=$(out)/share/qv2ray/lang"
> +  ];
> +
> +  preConfigure = ''
> +    export _QV2RAY_BUILD_INFO_="Qv2ray Nixpkgs"
> +    export _QV2RAY_BUILD_EXTRA_INFO_="(Nixpkgs build) $(uname -a | cut -d " " -f3,13)"

including the uname is impure. Better use something generic like "nixpkgs".
