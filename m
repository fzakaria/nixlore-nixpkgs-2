From: "AnatolyPopov" <AnatolyPopov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oraclejdk17: init at 17.0.3.1
Date: Wed, 25 May 2022 11:22:40 +0000
Message-ID: <174272.rc881535294@nixpkgs.nixlore.dev>
In-Reply-To: <174272.rc880921285@nixpkgs.nixlore.dev>
References: <174272@nixpkgs.nixlore.dev> <174272.rc880921285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174272#discussion_r881535294
X-GitHub-Login: AnatolyPopov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/oraclejdk/jdk17-linux.nix b/pkgs/development/compilers/oraclejdk/jdk17-linux.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +let result = stdenv.mkDerivation rec {
> +  pname = "oraclejdk";
> +  version = "17.0.3.1";
> +
> +  src = fetchzip {
> +    name = "jdk-${version}_linux-x64_bin.tar.gz";
> +    url = "https://www.oracle.com/java/technologies/downloads/#java17";

Ah, sure, forget to change `fetchzip` to `requireFile`, fixed. However not sure if the direct link to tar can be added here since I'm not sure about the license.
