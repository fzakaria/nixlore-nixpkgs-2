From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] gomod2nix: init at 1.3.0
Date: Tue, 23 Aug 2022 21:13:20 +0000
Message-ID: <188035.rc953114534@nixpkgs.nixlore.dev>
In-Reply-To: <188035.rc953053451@nixpkgs.nixlore.dev>
References: <188035@nixpkgs.nixlore.dev> <188035.rc953053451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188035#discussion_r953114534
X-GitHub-Login: SuperSandro2000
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

This already demonstrates a problem we could be facing more often in the future: How do we want to keep those scripts in sync? We should probably extract them and make them reusable.
