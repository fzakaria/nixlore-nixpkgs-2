From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomod2nix: init at 1.5.0
Date: Tue, 30 Aug 2022 13:43:07 +0000
Message-ID: <188272.rc958500519@nixpkgs.nixlore.dev>
In-Reply-To: <188272.rc958478640@nixpkgs.nixlore.dev>
References: <188272@nixpkgs.nixlore.dev> <188272.rc958478640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188272#discussion_r958500519
X-GitHub-Login: 06kellyjac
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

yeah higher compile lower usually works, as long as "Falling back" uses the latest go we have it's probably good

also yeah the version in go.mod is *meant* (sometimes devs don't actually update this) to specify the *lowest* version of go it compiles with
Using a newer one should always be preferable unless something actually breaks
