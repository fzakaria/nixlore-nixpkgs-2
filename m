From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: init at 6.3.0
Date: Tue, 19 Apr 2022 15:03:53 +0000
Message-ID: <169296.rc853184856@nixpkgs.nixlore.dev>
In-Reply-To: <169296.patch.5baa20d7c8bd@nixpkgs.nixlore.dev>
References: <169296@nixpkgs.nixlore.dev> <169296.patch.5baa20d7c8bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169296#discussion_r853184856
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/qtModule.nix b/pkgs/development/libraries/qt-6/qtModule.nix
> @@ -0,0 +1,52 @@
> [...]
> +  ];
> +  propagatedBuildInputs = args.qtInputs ++ (args.propagatedBuildInputs or [ ]);
> +
> +  outputs = args.outputs or [ "out" "dev" ];
> +
> +  # help cmake to find $dev/lib/cmake
> +  setupHook = args.setupHook or (writeText "setup-hook.sh" ''
> +    echo "qtModule setupHook: add to QT_ADDITIONAL_PACKAGES_PREFIX_PATH: $1"

add &rarr; adding
