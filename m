From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.paperwork-backend: Fix tests
Date: Wed, 24 Aug 2022 18:27:09 +0000
Message-ID: <187707.rc954148453@nixpkgs.nixlore.dev>
In-Reply-To: <187707.rc954137589@nixpkgs.nixlore.dev>
References: <187707@nixpkgs.nixlore.dev> <187707.rc954137589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187707#discussion_r954148453
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperwork/paperwork-backend.nix b/pkgs/applications/office/paperwork/paperwork-backend.nix
> @@ -30,48 +31,63 @@ buildPythonPackage rec {
> [...]
>  
> -  checkInputs = [ openpaperwork-gtk psutil pkgs.libreoffice ];
> +  disabledTests = [
> +    # Disable flaky test on build servers
> +    # https://gitlab.gnome.org/World/OpenPaperwork/paperwork/-/issues/1035
> +    "test_import_duplicated_docx"
> +    # TypeError: Skipped expected string as 'msg' parameter, got 'bool' instead
> +    "test_scan"

unittestCheckHook works instead. and it is more correct because the makefile uses unittest https://gitlab.gnome.org/World/OpenPaperwork/paperwork/-/blob/develop/paperwork-backend/Makefile#L37
