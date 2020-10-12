From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-edit: fix Darwin build
Date: Mon, 12 Oct 2020 18:49:56 +0000
Message-ID: <100289.rc503474533@nixpkgs.nixlore.dev>
In-Reply-To: <100289.patch.f91426713b85@nixpkgs.nixlore.dev>
References: <100289@nixpkgs.nixlore.dev> <100289.patch.f91426713b85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100289#discussion_r503474533
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/cargo-edit/default.nix b/pkgs/tools/package-management/cargo-edit/default.nix
> @@ -15,15 +14,25 @@ rustPlatform.buildRustPackage rec {
> [...]
> +    description =
> +      "A utility for managing cargo dependencies from the command line";
>      homepage = "https://github.com/killercup/cargo-edit";
> -    license = with licenses; [ asl20 /* or */ mit ];
> +    license = with licenses; [
> +      asl20 # or
> +      mit
> +    ];

Are these changes necessary? Did nixpkgs-fmt make them?
