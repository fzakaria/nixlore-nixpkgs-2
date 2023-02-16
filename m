From: "jordanisaacs" <jordanisaacs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/rust/lib: Add `toTargetVendor`
Date: Thu, 16 Feb 2023 00:02:36 +0000
Message-ID: <216555.rc1107869349@nixpkgs.nixlore.dev>
In-Reply-To: <216555.rc1107868429@nixpkgs.nixlore.dev>
References: <216555@nixpkgs.nixlore.dev> <216555.rc1107868429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216555#discussion_r1107869349
X-GitHub-Login: jordanisaacs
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

I can just run nixpkgs-fmt in a first commit. I was trying to keep it consistent with the rest of the file.
