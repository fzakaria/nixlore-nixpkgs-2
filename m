From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] writeShellApplication: init
Date: Fri, 05 Nov 2021 20:53:54 +0000
Message-ID: <141400.rc743971188@nixpkgs.nixlore.dev>
In-Reply-To: <141400.patch.174995d14f68@nixpkgs.nixlore.dev>
References: <141400@nixpkgs.nixlore.dev> <141400.patch.174995d14f68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141400#discussion_r743971188
X-GitHub-Login: roberth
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

This assumes that `runtimeShell` is the same shell implementation and version as this one.
Seems like a fair assumption, but perhaps you could document this assumption and maybe check it (not sure).
