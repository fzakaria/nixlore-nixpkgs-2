From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_Add_'extraLdPath'_option_to_JetBrains_products_?= =?utf-8?q?&_Fix_JDK_download_fea=E2=80=A6?=
Date: Mon, 15 Feb 2021 01:46:13 +0000
Message-ID: <112268.rc575903692@nixpkgs.nixlore.dev>
In-Reply-To: <112268.patch.2619796a1fb3@nixpkgs.nixlore.dev>
References: <112268@nixpkgs.nixlore.dev> <112268.patch.2619796a1fb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112268#discussion_r575903692
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/common.nix b/pkgs/applications/editors/jetbrains/common.nix
> @@ -72,11 +72,11 @@ with stdenv; lib.makeOverridable mkDerivation rec {
>  
>      makeWrapper "$out/$name/bin/${loName}.sh" "$out/bin/${execName}" \
>        --prefix PATH : "$out/libexec/${name}:${lib.optionalString (stdenv.isDarwin) "${jdk}/jdk/Contents/Home/bin:"}${lib.makeBinPath [ jdk coreutils gnugrep which git ]}" \
> -      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath (extraLdPath ++ [

Please append extraLdPaths.
