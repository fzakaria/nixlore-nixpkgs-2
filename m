From: "wirew0rm" <wirew0rm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scenebuilder: 15.0.1 -> 20.0.0, enable javaFX and webkit
Date: Sat, 05 Aug 2023 19:00:11 +0000
Message-ID: <239254.rc1285109709@nixpkgs.nixlore.dev>
In-Reply-To: <239254.patch.b881156cec7b@nixpkgs.nixlore.dev>
References: <239254@nixpkgs.nixlore.dev> <239254.patch.b881156cec7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239254#discussion_r1285109709
X-GitHub-Login: wirew0rm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/scenebuilder/default.nix b/pkgs/development/tools/scenebuilder/default.nix
> @@ -32,7 +45,7 @@ maven.buildMavenPackage rec {
>    '';
>  
>    postFixup = ''
> -    makeWrapper ${jre}/bin/java $out/bin/${pname} \
> +    makeWrapper ${jdk}/bin/java $out/bin/${pname} \

Shouldn't using the jre instead of the full jdk reduce the size of the closure?
