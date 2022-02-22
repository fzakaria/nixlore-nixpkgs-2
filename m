From: "ozkutuk" <ozkutuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.videocr: init at 0.1.6
Date: Tue, 22 Feb 2022 21:11:48 +0000
Message-ID: <161418.rc812361190@nixpkgs.nixlore.dev>
In-Reply-To: <161418.rc812304994@nixpkgs.nixlore.dev>
References: <161418@nixpkgs.nixlore.dev> <161418.rc812304994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161418#discussion_r812361190
X-GitHub-Login: ozkutuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/videocr/default.nix b/pkgs/development/python-modules/videocr/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace "opencv-python" "opencv"
> +    substituteInPlace videocr/constants.py \
> +      --replace "master" "main"
> +    substituteInPlace videocr/video.py \
> +      --replace '--tessdata-dir "{}"' '--tessdata-dir="{}"'

There are multiple issues on upstream regarding the primary branch renaming (https://github.com/apm1467/videocr/issues/36, https://github.com/apm1467/videocr/issues/39). Considering there have been no responses from the author on any of the issues and the last commit to the repo is in 2019, I think it is safe to say that the project is abandonware.
