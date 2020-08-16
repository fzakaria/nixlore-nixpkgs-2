From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qosmic: init at 1.6.0
Date: Sun, 16 Aug 2020 19:05:10 +0000
Message-ID: <95574.rc471146992@nixpkgs.nixlore.dev>
In-Reply-To: <95574.rc471107654@nixpkgs.nixlore.dev>
References: <95574@nixpkgs.nixlore.dev> <95574.rc471107654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95574#discussion_r471146992
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/qosmic/default.nix b/pkgs/applications/graphics/qosmic/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    libjpeg
> +  ];
> +  installPhase = ''
> +    runHook preInstall
> +
> +    INSTALL_ROOT=$out make install
> +    mv $out/usr/bin $out/bin
> +    mv $out/usr/share $out/share

That's indeed a great cleanup! Proposed it upstream in https://github.com/bitsed/qosmic/pull/39 and in the mean time added that commit as a patch here.
