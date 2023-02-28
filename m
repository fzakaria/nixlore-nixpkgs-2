From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-cola: update dependencies and make it work in darwin
Date: Tue, 28 Feb 2023 16:59:34 +0000
Message-ID: <218818.rc1120428698@nixpkgs.nixlore.dev>
In-Reply-To: <218818.patch.6f1d2013c0f6@nixpkgs.nixlore.dev>
References: <218818@nixpkgs.nixlore.dev> <218818.patch.6f1d2013c0f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218818#discussion_r1120428698
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-cola/default.nix b/pkgs/applications/version-management/git-cola/default.nix
> @@ -14,11 +11,23 @@ in buildPythonApplication rec {
> [...]
> +  # https://github.com/git-cola/git-cola/commit/6c5c5c6c888ee1a095fc1ca5521af9a03b833205
> +  postPatch = ''
> +    substituteInPlace pytest.ini \
> +      --replace "--flake8" ""
> +  '';
> +
> +  propagatedBuildInputs = with python3Packages; [ git pyqt5 qtpy send2trash ];
> +  nativeBuildInputs = [ gettext qt5.wrapQtAppsHook ];

Makes sense to place gettext in nativeBuildInputs :+1:
