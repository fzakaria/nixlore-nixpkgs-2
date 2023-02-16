From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/rust/lib: Add `toTargetVendor`
Date: Thu, 16 Feb 2023 00:07:47 +0000
Message-ID: <216555.rc1107872404@nixpkgs.nixlore.dev>
In-Reply-To: <216555.rc1107868429@nixpkgs.nixlore.dev>
References: <216555@nixpkgs.nixlore.dev> <216555.rc1107868429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216555#discussion_r1107872404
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

You don't have to run nixpkgs-fmt. I'm not exactly sure what you are referring to in terms of consistency because I don't see any other line with a 4-space indentation, but this might be more consistent with the formatting of the rest of the file
```suggestion
  toTargetVendor = platform: let
    inherit (platform.parsed) vendor;
  in platform.rustc.platform.vendor or {
    "w64" = "pc";
  }.${vendor.name} or vendor.name;
```
