From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] writeShellApplication: init
Date: Mon, 08 Nov 2021 04:22:24 +0000
Message-ID: <141400.rc744397398@nixpkgs.nixlore.dev>
In-Reply-To: <141400.rc743971188@nixpkgs.nixlore.dev>
References: <141400@nixpkgs.nixlore.dev> <141400.rc743971188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141400#discussion_r744397398
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -249,6 +249,51 @@ rec {
> [...]
> +
> +        export PATH="${lib.makeBinPath runtimeInputs}:$PATH"
> +
> +        ${text}
> +      '';
> +
> +      checkPhase = if checkPhase == null then ''
> +        ${stdenv.shell} -n $out/bin/${name}

Documented :)
