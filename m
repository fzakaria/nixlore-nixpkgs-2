From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] msbuild / omnisharp-roslyn updates
Date: Thu, 31 Dec 2020 07:55:50 +0000
Message-ID: <107977.rc550422001@nixpkgs.nixlore.dev>
In-Reply-To: <107977.patch.76d615532baa@nixpkgs.nixlore.dev>
References: <107977@nixpkgs.nixlore.dev> <107977.patch.76d615532baa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107977#discussion_r550422001
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/msbuild/default.nix b/pkgs/development/tools/build-managers/msbuild/default.nix
> @@ -33,13 +33,19 @@ stdenv.mkDerivation rec {
> [...]
> 
>    # https://github.com/NixOS/nixpkgs/issues/38991
>    # bash: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8)
>    LOCALE_ARCHIVE = stdenv.lib.optionalString stdenv.isLinux
>        "${glibcLocales}/lib/locale/locale-archive";
> 
> +  postPatch = ''
> +    sed -i -e "/<\/projectImportSearchPaths>/a <property name=\"MSBuildExtensionsPath\" value=\"$out/lib/mono/xbuild\"/>" \

Can we use substituteInPlace?
