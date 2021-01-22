From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.idea-ultimate: add zlib fhs
Date: Fri, 22 Jan 2021 17:53:30 +0000
Message-ID: <93832.rc562803431@nixpkgs.nixlore.dev>
In-Reply-To: <93832.patch.869676e3c99d@nixpkgs.nixlore.dev>
References: <93832@nixpkgs.nixlore.dev> <93832.patch.869676e3c99d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93832#discussion_r562803431
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/common.nix b/pkgs/applications/editors/jetbrains/common.nix
> @@ -74,6 +80,10 @@ with stdenv; lib.makeOverridable mkDerivation rec {
>        --set ANDROID_JAVA_HOME "$jdk" \
>        --set JAVA_HOME "$jdk"
>  
> +    ${
> +      if (wrap != null) then "mv $out/bin/${execName} $out/libexec/_${execName} && makeWrapper ${wrap}/bin/${loName}-fhs $out/bin/${execName} --add-flags $out/libexec/_${execName}" else ""

Please use lib.optional here.
