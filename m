From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] streamdeck-ui: init at 2.0.4
Date: Fri, 15 Jul 2022 23:49:24 +0000
Message-ID: <177240.rc922581386@nixpkgs.nixlore.dev>
In-Reply-To: <177240.patch.879407cf60dc@nixpkgs.nixlore.dev>
References: <177240@nixpkgs.nixlore.dev> <177240.patch.879407cf60dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177240#discussion_r922581386
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/streamdeck/default.nix b/pkgs/development/python-modules/streamdeck/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  patches = [
> +    # substitute libusb path
> +    (substituteAll {
> +      src = ./hardcode-libusb.patch;
> +      libusb = "${pkgs.hidapi}/lib/libhidapi-libusb${stdenv.hostPlatform.extensions.sharedLibrary}";
> +    })
> +  ];

Please add a pythonImportsCheck and ``doCheck = false;`` since the repo has no tests
