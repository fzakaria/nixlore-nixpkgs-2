From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: init at 6.3.0
Date: Tue, 19 Apr 2022 15:53:13 +0000
Message-ID: <169296.rc853235141@nixpkgs.nixlore.dev>
In-Reply-To: <169296.rc853184856@nixpkgs.nixlore.dev>
References: <169296@nixpkgs.nixlore.dev> <169296.rc853184856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169296#discussion_r853235141
X-GitHub-Login: NickCao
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

Maybe this should be turned into a proper env hook. Still I'm curious: why can't qt find other components use standard cmake mechanisms?
