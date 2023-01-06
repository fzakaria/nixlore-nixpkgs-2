From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avalanchego: init at 1.9.7
Date: Fri, 06 Jan 2023 17:37:39 +0000
Message-ID: <208376.rc1063640486@nixpkgs.nixlore.dev>
In-Reply-To: <208376.rc1063635458@nixpkgs.nixlore.dev>
References: <208376@nixpkgs.nixlore.dev> <208376.rc1063635458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208376#discussion_r1063640486
X-GitHub-Login: tricktron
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

If we conditionally apply the patch, then we get two different vendor hashes because the dependencies are different, once with `github.com/zondax/hid v0.9.1-0.20220302062450-5552068d2266` (Linux, without the patch) and once with `github.com/zondax/hid v0.9.1` (Darwin with the patch).
