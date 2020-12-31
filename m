From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] msbuild / omnisharp-roslyn updates
Date: Thu, 31 Dec 2020 14:07:45 +0000
Message-ID: <107977.rc550490355@nixpkgs.nixlore.dev>
In-Reply-To: <107977.rc550422001@nixpkgs.nixlore.dev>
References: <107977@nixpkgs.nixlore.dev> <107977.rc550422001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107977#discussion_r550490355
X-GitHub-Login: corngood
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

Well it's inserting above the matched line, rather than replacing it.  It could be done with a substitution, but I'm not sure if it would be clearer.
