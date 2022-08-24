From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] gomod2nix: init at 1.3.0
Date: Wed, 24 Aug 2022 01:50:22 +0000
Message-ID: <188035.rc953248868@nixpkgs.nixlore.dev>
In-Reply-To: <188035.rc953053451@nixpkgs.nixlore.dev>
References: <188035@nixpkgs.nixlore.dev> <188035.rc953053451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188035#discussion_r953248868
X-GitHub-Login: zowoq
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

> `CGO_ENABLED` was never broken with gomod2nix, we concat all the attrs passed by users with the generated ones.

What about cross? That's why it was added in https://github.com/NixOS/nixpkgs/pull/177594.
