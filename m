From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentsdb: 2.4.0 -> 2.4.1
Date: Mon, 30 Jan 2023 11:12:48 +0000
Message-ID: <213485.rc1090486981@nixpkgs.nixlore.dev>
In-Reply-To: <213485.patch.b8fd3acdf3f1@nixpkgs.nixlore.dev>
References: <213485@nixpkgs.nixlore.dev> <213485.patch.b8fd3acdf3f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213485#discussion_r1090486981
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/opentsdb/default.nix b/pkgs/tools/misc/opentsdb/default.nix
> @@ -1,34 +1,228 @@
> [...]
>  
> -let jdk = jdk8; jre = jdk8.jre; in
> -
> -stdenv.mkDerivation rec {
> +let
> +  jdk = jdk8;
> +  jre = jdk8.jre;
> +  include = {

Maybe it would be preferable to use `fetchMavenArtifact` or URLs using `mirror://maven/` instead of the direct `https://repo1.maven.org/maven2/`
