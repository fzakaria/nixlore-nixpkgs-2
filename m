From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] gomod2nix: init at 1.3.0
Date: Wed, 24 Aug 2022 04:06:00 +0000
Message-ID: <188035.rc953320531@nixpkgs.nixlore.dev>
In-Reply-To: <188035.rc953053451@nixpkgs.nixlore.dev>
References: <188035@nixpkgs.nixlore.dev> <188035.rc953053451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188035#discussion_r953320531
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gomod2nix/builder/default.nix b/pkgs/development/tools/gomod2nix/builder/default.nix
> @@ -0,0 +1,387 @@
> [...]
> +        nativeBuildInputs = [ removeReferencesTo go ] ++ nativeBuildInputs;
> +
> +        inherit (go) GOOS GOARCH;
> +
> +        GO_NO_VENDOR_CHECKS = "1";
> +
> +        GO111MODULE = "on";
> +        GOFLAGS = "-mod=vendor";

I've not had any issues with cross myself, but I'm also not typically a user of Cgo.
I've enabled it by default in a similar fashion now just in case.
