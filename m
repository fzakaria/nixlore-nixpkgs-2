From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avalanchego: init at 1.9.7
Date: Fri, 06 Jan 2023 18:16:26 +0000
Message-ID: <208376.rc1063670516@nixpkgs.nixlore.dev>
In-Reply-To: <208376.rc1063635458@nixpkgs.nixlore.dev>
References: <208376@nixpkgs.nixlore.dev> <208376.rc1063635458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208376#discussion_r1063670516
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

Usually, I only patch the minimal needed changes. If a change is only needed for one platform, I guard it behind that platform because then I know for sure that it will still work on all other platforms. In addition, all future breaking changes with the patch will only break one platform.

But this is just my personal approach and I am fine with your solution.
