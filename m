From: "Avaq" <Avaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python310Packages.paddleocr: init
Date: Tue, 15 Aug 2023 08:58:13 +0000
Message-ID: <249297.rc1294350028@nixpkgs.nixlore.dev>
In-Reply-To: <249297@nixpkgs.nixlore.dev>
References: <249297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249297#discussion_r1294350028
X-GitHub-Login: Avaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/paddleocr/requirements-txt.patch b/pkgs/development/python-modules/paddleocr/requirements-txt.patch
> @@ -0,0 +1,26 @@
> [...]
> + premailer
> +@@ -16,4 +12,4 @@ openpyxl
> + attrdict
> + Polygon3
> + lanms-neo==1.0.2
> +-PyMuPDF<1.21.0
> +\ No newline at end of file
> ++PyMuPDF

PyMuPDF in nixpkgs is already at a version greater than 1.21; I looked through the commit history in PaddleOCR to see if there's a reason for the pinning, but couldn't find one. I removed the restriction and it did not break PaddleOCR for the purposes I'm using it for. However, I can see this change potentially breaking something.
