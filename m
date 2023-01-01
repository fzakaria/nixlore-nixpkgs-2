From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age: 1.0.0 -> 1.1.1
Date: Sun, 01 Jan 2023 20:05:32 +0000
Message-ID: <208043.rc1059790438@nixpkgs.nixlore.dev>
In-Reply-To: <208043.rc1059695759@nixpkgs.nixlore.dev>
References: <208043@nixpkgs.nixlore.dev> <208043.rc1059695759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208043#discussion_r1059790438
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/age/default.nix b/pkgs/tools/security/age/default.nix
> @@ -1,17 +1,39 @@
> [...]
>  
>  buildGoModule rec {
>    pname = "age";
> -  version = "1.0.0";
> -  vendorSha256 = "sha256-Hdsd+epcLFLkeHzJ2CUu4ss1qOd0+lTjhfs9MhI5Weg=";
> +  version = "1.1.1";
> +  vendorSha256 = "sha256-x2+r03A3lFn/VqpiC5/IEWQUNFZbcPQM9wHTYknAck8=";
> +  proxyVendor = true;

* Due to use of `//go:embed` we wouldn't need even need `proxyVendor = true`. I forgot it there from a previous iteration. Now removed.

* Verified it runs the same tests.
```
# modified derivation with `preCheck = ''buildFlagsArray+=("-v")'';`
% nix build --allow-dirty -Lv --no-link .#age |& grep '=== RUN' | sed 's/^age> //' > /tmp/age-nix-build.tests

# age repo. current main.
% go test -v ./... |& grep '=== RUN' > /tmp/age-repo-main.tests

% diff -u /tmp/age-{nix-build,repo-main}.tests
%
```

* Added the missing colon to the commit message.
