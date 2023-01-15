From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.monai: unbreak
Date: Sun, 15 Jan 2023 07:22:56 +0000
Message-ID: <205721.rc1070521434@nixpkgs.nixlore.dev>
In-Reply-To: <205721.rc1070518849@nixpkgs.nixlore.dev>
References: <205721@nixpkgs.nixlore.dev> <205721.rc1070518849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205721#discussion_r1070521434
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/monai/default.nix b/pkgs/development/python-modules/monai/default.nix
> @@ -12,19 +12,19 @@
> [...]
> -    hash = "sha256-BnsgZpkXsY2l6inuzOkuvK4zJqYs2dj7jF5gKKiLnZM=";
> +    hash = "sha256-XTjZhynIiFtFjJSW6rRAnpErZvf6QHkuK4e2L6l3naM=";
>    };
>  
>    # Ninja is not detected by setuptools for some reason even though it's present:
>    postPatch = ''
> -    substituteInPlace "setup.cfg" --replace "ninja" ""
> +    substituteInPlace "setup.cfg" --replace "    ninja" ""

It's because they added an installation option `monai[ninja]` so `setup.cfg` got a line `ninja =` which we don't want to match.
