From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.opencv4: fix installation metadata
Date: Tue, 18 Jan 2022 02:45:39 +0000
Message-ID: <153373.rc786379800@nixpkgs.nixlore.dev>
In-Reply-To: <153373.patch.694f92266664@nixpkgs.nixlore.dev>
References: <153373@nixpkgs.nixlore.dev> <153373.patch.694f92266664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153373#discussion_r786379800
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
> @@ -333,6 +338,21 @@ stdenv.mkDerivation {
>    postInstall = ''
>      sed -i "s|{exec_prefix}/$out|{exec_prefix}|;s|{prefix}/$out|{prefix}|" \
>        "$out/lib/pkgconfig/opencv4.pc"
> +  ''
> +  # install python distribution information, so other packages can `import opencv`

I think other packages do `import cv2` and it has always worked with `python3Packages.opencv4`? What hadn't worked is setuptools checking for requirements
