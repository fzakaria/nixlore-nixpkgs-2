From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: init at 6.3.0
Date: Wed, 04 May 2022 20:56:22 +0000
Message-ID: <169296.rc865379041@nixpkgs.nixlore.dev>
In-Reply-To: <169296.patch.5baa20d7c8bd@nixpkgs.nixlore.dev>
References: <169296@nixpkgs.nixlore.dev> <169296.patch.5baa20d7c8bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169296#discussion_r865379041
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
> @@ -0,0 +1,264 @@
> [...]
> +    "-DQT_FEATURE_openssl_linked=ON"
> +  ];
> +
> +  outputs = [ "out" "dev" ];
> +
> +  postInstall = ''
> +    mkdir -p $dev
> +    mv $out/mkspecs $out/bin $out/libexec $dev/

Please use moveToOutput.
