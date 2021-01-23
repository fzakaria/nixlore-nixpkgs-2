From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.idea-ultimate: add zlib fhs
Date: Sat, 23 Jan 2021 16:00:15 +0000
Message-ID: <93832.rc563168465@nixpkgs.nixlore.dev>
In-Reply-To: <93832.rc562803431@nixpkgs.nixlore.dev>
References: <93832@nixpkgs.nixlore.dev> <93832.rc562803431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93832#discussion_r563168465
X-GitHub-Login: Mic92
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

lib.optionalString actually.
