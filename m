From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomod2nix: init at 1.5.0
Date: Fri, 02 Sep 2022 05:38:40 +0000
Message-ID: <188272.rc961304166@nixpkgs.nixlore.dev>
In-Reply-To: <188272.rc958478640@nixpkgs.nixlore.dev>
References: <188272@nixpkgs.nixlore.dev> <188272.rc958478640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188272#discussion_r961304166
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/gomod2nix/default.nix b/pkgs/build-support/go/gomod2nix/default.nix
> @@ -0,0 +1,431 @@
> [...]
> +  (
> +    let
> +      goVersion = goMod.go;
> +      goAttr = "go_" + (replaceStrings [ "." ] [ "_" ] goVersion);
> +    in
> +    (
> +      if hasAttr goAttr pkgs then pkgs.${goAttr}
> +      else trace "go.mod specified Go version ${goVersion} but doesn't exist. Falling back to ${pkgs.go.version}." pkgs.go

You're completely right and I've changed my mind about how this functionality works:
It now works as an assertion rather than selecting whatever go.mod specifies.

It will default to the highest compatible version and throw an error if the minimum version specified in go.mod can't be satisfied instead.
