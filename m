From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocrmypdf: 9.8.2 -> 10.2.0
Date: Sat, 11 Jul 2020 12:54:00 +0000
Message-ID: <92789.rc453192352@nixpkgs.nixlore.dev>
In-Reply-To: <92789.rc453187267@nixpkgs.nixlore.dev>
References: <92789@nixpkgs.nixlore.dev> <92789.rc453187267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92789#discussion_r453192352
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/ocrmypdf/default.nix b/pkgs/tools/text/ocrmypdf/default.nix
> @@ -77,23 +79,7 @@ buildPythonApplication rec {
> [...]
> -    and not test_tesseract_crash_autorotate \
> -    and not test_ghostscript_pdfa_failure \
> -    and not test_gs_render_failure \
> -    and not test_gs_raster_failure \
> -    and not test_bad_utf8 \
> -    and not test_old_unpaper'
> -  '';
> +  #doCheck = false;

I had the exact same thought proces as you two just had.

EDIT: But my guess is we have multiple packages where tests take forever. So both could be removed
