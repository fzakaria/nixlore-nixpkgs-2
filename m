From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edgetx: init at 2.6.0
Date: Sun, 26 Dec 2021 21:18:28 +0000
Message-ID: <152091.rc775285856@nixpkgs.nixlore.dev>
In-Reply-To: <152091.rc775278773@nixpkgs.nixlore.dev>
References: <152091@nixpkgs.nixlore.dev> <152091.rc775278773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152091#discussion_r775285856
X-GitHub-Login: wucke13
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

However, I'm not in favor of using substituteInplace. [There](https://github.com/EdgeTX/edgetx/blob/main/companion/src/burnconfigdialog.cpp#L88) is both `/usr/bin/local/dfu-util` and `/usr/bin/dfu-util`. Catching both cases using the regex seems like an elegant solution to me?
