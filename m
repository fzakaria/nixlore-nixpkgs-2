From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.videocr: init at 0.1.6
Date: Tue, 22 Feb 2022 19:52:47 +0000
Message-ID: <161418.rc812305191@nixpkgs.nixlore.dev>
In-Reply-To: <161418.patch.c995349365e8@nixpkgs.nixlore.dev>
References: <161418@nixpkgs.nixlore.dev> <161418.patch.c995349365e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161418#discussion_r812305191
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/videocr/default.nix b/pkgs/development/python-modules/videocr/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace "opencv-python" "opencv"
> +    substituteInPlace videocr/constants.py \
> +      --replace "master" "main"
> +    substituteInPlace videocr/video.py \
> +      --replace '--tessdata-dir "{}"' '--tessdata-dir="{}"'
> +  '';

```suggestion
  '';
  
  # project has no tests
  doCheck = false;
```
