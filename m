From: "eigengrau" <eigengrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ballerina: init at 2201.1.0
Date: Thu, 14 Jul 2022 07:20:05 +0000
Message-ID: <181319.rc920834617@nixpkgs.nixlore.dev>
In-Reply-To: <181319.rc920280299@nixpkgs.nixlore.dev>
References: <181319@nixpkgs.nixlore.dev> <181319.rc920280299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181319#discussion_r920834617
X-GitHub-Login: eigengrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ballerina/default.nix b/pkgs/development/compilers/ballerina/default.nix
> @@ -0,0 +1,48 @@
> +{ ballerina, lib, writeText, runCommand, makeWrapper, fetchzip, stdenv, jdk11 }:
> +let
> +  version = "2201.1.0";
> +  codeName = "swan-lake";
> +  sha256 = "sha256-WZ6CvgnES1indYeMSuC3odDqwR2J27k+D8RktvHsELs=";
> +  jdk = jdk11;

I see that this would make it easier to override the JDK. Is this what you were aiming for? I had to change the parameter anyway, since `JAVA_HOME` was set improperly (it has to be `${jdk}/lib/openjdk`), and since this way we depend on the JDK being OpenJDK anyway, I’ve changed the function parameter accordingly. PTAL.
