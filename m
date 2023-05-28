From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdkmanager: init at 0.6.5
Date: Sun, 28 May 2023 18:16:33 +0000
Message-ID: <231324.rc1208617334@nixpkgs.nixlore.dev>
In-Reply-To: <231324.rc1208615001@nixpkgs.nixlore.dev>
References: <231324@nixpkgs.nixlore.dev> <231324.rc1208615001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231324#discussion_r1208617334
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sdkmanager/default.nix b/pkgs/development/python-modules/sdkmanager/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  ];
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/sdkmanager \
> +      --suffix PATH : ${lib.makeBinPath [ gnupg ]}
> +  '';
> +
> +  doCheck = false;

Fixed.
