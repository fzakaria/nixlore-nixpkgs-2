From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_power-profiles-daemon:_0.8.1_=E2=86=92_0.10.1?=
Date: Sat, 30 Oct 2021 12:59:57 +0000
Message-ID: <143620.rc739652029@nixpkgs.nixlore.dev>
In-Reply-To: <143620.rc739649511@nixpkgs.nixlore.dev>
References: <143620@nixpkgs.nixlore.dev> <143620.rc739649511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143620#discussion_r739652029
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/power-profiles-daemon/default.nix b/pkgs/os-specific/linux/power-profiles-daemon/default.nix
> @@ -43,26 +68,101 @@ stdenv.mkDerivation rec {
> [...]
> +    addToSearchPath GI_TYPELIB_PATH "${testTypelibPath}"
> +    GI_TYPELIB_PATH_original=$GI_TYPELIB_PATH
> +  '';
> +
> +  postConfigure = ''
> +    GI_TYPELIB_PATH=$GI_TYPELIB_PATH_original
> +    unset GI_TYPELIB_PATH_original
> +  '';

Oh that is what it does, just export was missing. I wasn't sure why it was not working.
