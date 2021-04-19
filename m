From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: Decouple from JDK 8 and support Java Toolchains
Date: Mon, 19 Apr 2021 17:58:11 +0000
Message-ID: <119444.rc616060332@nixpkgs.nixlore.dev>
In-Reply-To: <119444.rc614181475@nixpkgs.nixlore.dev>
References: <119444@nixpkgs.nixlore.dev> <119444.rc614181475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119444#discussion_r616060332
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/openjfx/11.nix b/pkgs/development/compilers/openjdk/openjfx/11.nix
> @@ -7,9 +7,7 @@ let
>    update = ".0.3";
>    build = "1";
>    repover = "${major}${update}+${build}";
> -  gradle_ = (gradleGen.override {
> -    java = openjdk11-bootstrap;
> -  }).gradle_4_10;
> +  gradle_ = gradle_4_10.override { jdk = openjdk11-bootstrap; };

Should be fixed with 70c3509
