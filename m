From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Tue, 11 Oct 2022 07:59:50 +0000
Message-ID: <177272.rc991944391@nixpkgs.nixlore.dev>
In-Reply-To: <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r991944391
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -113,6 +108,42 @@ let
>    showLicense = showLicenseOrSourceType;
>    showSourceType = showLicenseOrSourceType;
>  
> +  # Extract a list of warnings from the derivation. Every warning has a `kind` and `message` field.
> +  # resolved warnings will be filtered
> +  generateWarnings = pkg: let
> +    issues = lib.pipe (pkg.meta.issues or []) [

No need for lib.pipe if we're only applying one function.
