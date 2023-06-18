From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codesign_allocate: use absolute path
Date: Sun, 18 Jun 2023 09:04:55 +0000
Message-ID: <238323.rc1233233819@nixpkgs.nixlore.dev>
In-Reply-To: <238323.patch.8e912feb2939@nixpkgs.nixlore.dev>
References: <238323@nixpkgs.nixlore.dev> <238323.patch.8e912feb2939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238323#discussion_r1233233819
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -402,6 +402,10 @@ rec {
>              inherit (selfDarwin) sigtool;
>            };
>  
> +          postLinkSignHook = darwin.postLinkSignHook.override {
> +            inherit (selfDarwin) sigtool;
> +          };
> +

We pass down `postLinkSignHook` from `stage0`. This hook uses `bootstrap-stage0-cctools` for signing. Without this we get:

```
output '/nix/store/6c0d8s1q70dbr73d7rjvlkvi1hlv3bnh-bootstrap-stage2-stdenv-darwin' is not allowed to refer to the following paths:
  /nix/store/0a7jd4wv0jicfn9czi136rir8wp6xnhm-cctools-port-949.0.1
  /nix/store/qwjr0yyapjjfcbw2mqp0ni97dbccjv12-ncurses-6.2
  /nix/store/xw2gjbxp31c01flxgnahsid2b0iva9sa-libtapi-1100.0.11
```

If we're not allowed to use `postLinkSignHook` with the real `cctools-port` in `stage2`, then I don't see what else we're supposed to use in that stage.
