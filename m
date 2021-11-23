From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] buildGraalvmNativeImage: init
Date: Tue, 23 Nov 2021 15:53:50 +0000
Message-ID: <147136.rc755268899@nixpkgs.nixlore.dev>
In-Reply-To: <147136.patch.f1c16183c8c7@nixpkgs.nixlore.dev>
References: <147136@nixpkgs.nixlore.dev> <147136.patch.f1c16183c8c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147136#discussion_r755268899
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/clojure/babashka.nix b/pkgs/development/interpreters/clojure/babashka.nix
> @@ -9,48 +9,14 @@ stdenv.mkDerivation rec {
> [...]
> -    mkdir -p $out/bin
> -    cp bb $out/bin/bb
> -
> -    runHook postInstall
> -  '';
> +  extraNativeImageBuildArgs = [
> +    "-H:+ReportExceptionStackTraces"
> +    "--verbose"

Does it make sense for `--verbose` to be here?
