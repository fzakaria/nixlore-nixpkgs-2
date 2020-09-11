From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Enable Qtile tests
Date: Fri, 11 Sep 2020 13:15:14 +0000
Message-ID: <93837.rc487036825@nixpkgs.nixlore.dev>
In-Reply-To: <93837.patch.4779dbaecdde@nixpkgs.nixlore.dev>
References: <93837@nixpkgs.nixlore.dev> <93837.patch.4779dbaecdde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93837#discussion_r487036825
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/qtile/default.nix b/pkgs/applications/window-managers/qtile/default.nix
> @@ -17,34 +26,60 @@ python37Packages.buildPythonApplication rec {
> [...]
> -
>    SETUPTOOLS_SCM_PRETEND_VERSION = version;
>  
>    nativeBuildInputs = [ pkgconfig ];
> -  buildInputs = [ glib libxcb cairo pango python37Packages.xcffib ];
> +  buildInputs = [ glib libxcb cairo pango pypa.xcffib librsvg ]; 
> +
> +  pythonPath = with pypa; [ xcffib cairocffi-xcffib setuptools setuptools_scm ];

Is this used?
