From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/90] meson: add Rust cross support
Date: Fri, 11 Feb 2022 08:09:40 +0000
Message-ID: <159064.rc804427532@nixpkgs.nixlore.dev>
In-Reply-To: <159064@nixpkgs.nixlore.dev>
References: <159064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159064#discussion_r804427532
X-GitHub-Login: jtojnar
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

Cannot really comment much about this other than that the cross file was in Meson expression [in the past](https://github.com/NixOS/nixpkgs/commit/8245230753d260b61b928fad7e00323f38ca450f). Not sure, what the reasons were for the move. cc @Ericson2314
