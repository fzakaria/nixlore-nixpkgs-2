From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/rust/lib: Add `toTargetVendor`
Date: Thu, 16 Feb 2023 00:00:53 +0000
Message-ID: <216555.rc1107868429@nixpkgs.nixlore.dev>
In-Reply-To: <216555.patch.66dccd88b838@nixpkgs.nixlore.dev>
References: <216555@nixpkgs.nixlore.dev> <216555.patch.66dccd88b838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216555#discussion_r1107868429
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/lib/default.nix b/pkgs/build-support/rust/lib/default.nix
> @@ -30,20 +30,27 @@ rec {
> [...]
> +  # https://doc.rust-lang.org/reference/conditional-compilation.html#target_vendor
> +  toTargetVendor = platform: let
> +      inherit (platform.parsed) vendor;
> +      vendor_ = platform.rustc.platform.vendor or {
> +        "w64" = "pc";
> +      }.${vendor.name} or vendor.name;
> +    in
> +      vendor_;

lgtm, just a formatting suggestion because I don't like the 4 line indentation and the name `vendor_` that we can avoid
```suggestion
  toTargetVendor = platform:
    let
      inherit (platform.parsed) vendor;
    in
    platform.rustc.platform.vendor or {
      "w64" = "pc";
    }.${vendor.name} or vendor.name;
```
