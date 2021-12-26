From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edgetx: init at 2.6.0
Date: Sun, 26 Dec 2021 19:47:27 +0000
Message-ID: <152091.rc775278773@nixpkgs.nixlore.dev>
In-Reply-To: <152091.patch.66aaf78a2f42@nixpkgs.nixlore.dev>
References: <152091@nixpkgs.nixlore.dev> <152091.patch.66aaf78a2f42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152091#discussion_r775278773
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/edgetx/default.nix b/pkgs/applications/misc/edgetx/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ cmake gcc-arm-embedded python3Packages.pillow ];
> +
> +  buildInputs = [ qtbase qtmultimedia qttranslations SDL ];
> +
> +  postPatch = ''
> +    sed -i companion/src/burnconfigdialog.cpp \

Could this be using `substituteInPlace`?
