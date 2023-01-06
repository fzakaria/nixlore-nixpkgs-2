From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avalanchego: init at 1.9.7
Date: Fri, 06 Jan 2023 17:39:24 +0000
Message-ID: <208376.rc1063642260@nixpkgs.nixlore.dev>
In-Reply-To: <208376.rc1063635458@nixpkgs.nixlore.dev>
References: <208376@nixpkgs.nixlore.dev> <208376.rc1063635458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208376#discussion_r1063642260
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/avalanchego/default.nix b/pkgs/applications/networking/avalanchego/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  })];
> +
> +  # go mod vendor has a bug, see: https://github.com/golang/go/issues/57529
> +  proxyVendor = true;
> +
> +  subPackages = [ "main" ];
> +
> +  vendorHash = "";

I would have expected we would want to patch all platforms, not just darwin, especially since after it merges and is consumed, we will definitely see it on all platforms; we can just patch darwin, but it seems extra brittle?

EDIT: yep, works as expected, even with patching linux: let me know if latest does not work for you on your darwin system. also thanks so much for tracking down and submitting the fix for this one, darwin is always a bit of a pain.
