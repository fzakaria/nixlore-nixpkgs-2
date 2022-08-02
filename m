From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_19: init at 1.19
Date: Tue, 02 Aug 2022 21:57:14 +0000
Message-ID: <181797.rc936059690@nixpkgs.nixlore.dev>
In-Reply-To: <181797.rc935624364@nixpkgs.nixlore.dev>
References: <181797@nixpkgs.nixlore.dev> <181797.rc935624364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181797#discussion_r936059690
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21970,6 +21970,17 @@ with pkgs;
> [...]
> +    inherit (darwin.apple_sdk_11_0.frameworks) Foundation Security;
> +  };
> +  buildGo119Module = darwin.apple_sdk_11_0.callPackage ../development/go-modules/generic {
> +    go = buildPackages.go_1_19;
> +  };
> +  buildGo119Package = darwin.apple_sdk_11_0.callPackage ../development/go-packages/generic {
> +    go = buildPackages.go_1_19;
> +  };

> Do we really need thi?

If you are asking if we need `buildGo119Package`, as long as we are still using `buildGoPackage` we need a versioned equivalent.
