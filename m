From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ccextractor: enable ocr and hardsub support
Date: Thu, 29 Jul 2021 09:40:46 +0000
Message-ID: <131849.rc678994143@nixpkgs.nixlore.dev>
In-Reply-To: <131849.patch.1f7e5632bd22@nixpkgs.nixlore.dev>
References: <131849@nixpkgs.nixlore.dev> <131849.patch.1f7e5632bd22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131849#discussion_r678994143
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/ccextractor/default.nix b/pkgs/applications/video/ccextractor/default.nix
> @@ -15,11 +30,23 @@ stdenv.mkDerivation rec {
> [...]
> +    wrapProgram "$out/bin/ccextractor" \
> +      --set TESSDATA_PREFIX "${tesseract4}/share/"
> +  '';
> +
> +  meta = with lib; {
>      homepage = "https://www.ccextractor.org";
>      description = "Tool that produces subtitles from closed caption data in videos";
>      longDescription = ''

Can you mark it broken on aarch64 and report the build failure to upstream?
