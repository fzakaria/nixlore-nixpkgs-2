From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] writeShellApplication: init
Date: Tue, 12 Oct 2021 20:43:42 +0000
Message-ID: <141400.rc727489920@nixpkgs.nixlore.dev>
In-Reply-To: <141400.patch.174995d14f68@nixpkgs.nixlore.dev>
References: <141400@nixpkgs.nixlore.dev> <141400.patch.174995d14f68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141400#discussion_r727489920
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -249,6 +249,51 @@ rec {
> [...]
> +        ${text}
> +      '';
> +
> +      checkPhase = if checkPhase == null then ''
> +        ${stdenv.shell} -n $out/bin/${name}
> +        ${shellcheck}/bin/shellcheck $out/bin/${name}
> +      ''
> +      else checkPhase;

What If I want to add something to checkPhase?
