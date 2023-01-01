From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age: 1.0.0 -> 1.1.1
Date: Sun, 01 Jan 2023 02:33:59 +0000
Message-ID: <208043.rc1059698307@nixpkgs.nixlore.dev>
In-Reply-To: <208043.rc1059695759@nixpkgs.nixlore.dev>
References: <208043@nixpkgs.nixlore.dev> <208043.rc1059695759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208043#discussion_r1059698307
X-GitHub-Login: zowoq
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

Sorry, I didn't look closely enough at the output so my previous comment may be incorrect. It skips downloading some things during the tests, I haven't checked if it is actually skipping tests. 

With proxyVendor
```
running tests
go: downloading c2sp.org/CCTV/age v0.0.0-20221230231406-5ea85644bd03
ok      filippo.io/age  0.379s
ok      filippo.io/age/agessh   0.308s
ok      filippo.io/age/armor    0.002s
go: downloading github.com/FiloSottile/go-internal v1.8.2-0.20220728122003-0ced171a3e0e
go: downloading github.com/pkg/diff v0.0.0-20210226163009-20ebb0f2a09e
go: downloading github.com/creack/pty v1.1.18
ok      filippo.io/age/cmd/age  0.402s
ok      filippo.io/age/internal/bech32  0.002s
ok      filippo.io/age/internal/format  0.001s
ok      filippo.io/age/internal/stream  0.006s
```

Without proxyVendor
```
running tests
ok      filippo.io/age  0.379s
ok      filippo.io/age/agessh   0.198s
ok      filippo.io/age/armor    0.002s
ok      filippo.io/age/cmd/age  0.400s
ok      filippo.io/age/internal/bech32  0.002s
ok      filippo.io/age/internal/format  0.001s
ok      filippo.io/age/internal/stream  0.007s
```

Also you commit message is missing a colon after the package name so CI didn't built it automatically.
