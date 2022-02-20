From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/90] meson: add Rust cross support
Date: Sun, 20 Feb 2022 22:52:33 +0000
Message-ID: <159064.rc810697435@nixpkgs.nixlore.dev>
In-Reply-To: <159064.rc804427532@nixpkgs.nixlore.dev>
References: <159064@nixpkgs.nixlore.dev> <159064.rc804427532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159064#discussion_r810697435
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/meson/default.nix b/pkgs/development/tools/build-managers/meson/default.nix
> @@ -63,7 +65,33 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> +  cpuFamily = with stdenv.targetPlatform;
> +    /**/ if isAarch32 then "arm"
> +    else if isAarch64 then "aarch64"
> +    else if isx86_32  then "x86"
> +    else if isx86_64  then "x86_64"
> +    else parsed.cpu.family + builtins.toString parsed.cpu.bits;
> +
> +  crossFile = if stdenv.hostPlatform == stdenv.targetPlatform then null else

@matthewbauer and I did this, and opened up an issue for "nix setup hooks", so that we could have some modularity without trying to do this stuff in bash instead of Nix
