From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildGoModule: add proxyVendor
Date: Sat, 31 Jul 2021 13:09:35 +0000
Message-ID: <131452.rc680357577@nixpkgs.nixlore.dev>
In-Reply-To: <131452.rc676192521@nixpkgs.nixlore.dev>
References: <131452@nixpkgs.nixlore.dev> <131452.rc676192521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131452#discussion_r680357577
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/go.section.md b/doc/languages-frameworks/go.section.md
> @@ -13,6 +13,7 @@ In the following is an example expression using `buildGoModule`, the following a
>  
>  - `vendorSha256`: is the hash of the output of the intermediate fetcher derivation. `vendorSha256` can also take `null` as an input. When `null` is used as a value, rather than fetching the dependencies and vendoring them, we use the vendoring included within the source repo. If you'd like to not have to update this field on dependency changes, run `go mod vendor` in your source repo and set `vendorSha256 = null;`
>  - `runVend`: runs the vend command to generate the vendor directory. This is useful if your code depends on c code and go mod tidy does not include the needed sources to build.
> +- `proxyVendor`: Fetches (go mod download) and proxies the vendor directory. This is useful if any dependency has case-insensitive conflicts.

> Also I think we should add that you should try to set this when you get a vendor hash mismatch on darwin.

Done.
