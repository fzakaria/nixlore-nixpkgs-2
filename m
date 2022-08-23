From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] gomod2nix: init at 1.3.0
Date: Tue, 23 Aug 2022 19:52:39 +0000
Message-ID: <188035.rc953053451@nixpkgs.nixlore.dev>
In-Reply-To: <188035.r1082745331@nixpkgs.nixlore.dev>
References: <188035@nixpkgs.nixlore.dev> <188035.r1082745331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188035#discussion_r953053451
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

Need something like 2c593e8e760c8d210ae135a4a7ee4bf6d227f6ba and e4515da3c236d9e17f564cdae130e15efb8eb2e2 for CGO_ENABLED.
