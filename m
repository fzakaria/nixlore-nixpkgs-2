From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: fix CVE-2023-28446
Date: Thu, 06 Apr 2023 13:55:54 +0000
Message-ID: <224804.rc1159837827@nixpkgs.nixlore.dev>
In-Reply-To: <224804.patch.531c554627c6@nixpkgs.nixlore.dev>
References: <224804@nixpkgs.nixlore.dev> <224804.patch.531c554627c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224804#discussion_r1159837827
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/deno/default.nix b/pkgs/development/web/deno/default.nix
> @@ -23,9 +24,18 @@ rustPlatform.buildRustPackage rec {
> [...]
> -  cargoSha256 = "sha256-DZICb85B9pWT8bV06FYjS604RdomB5nqtR55R00CT8c=";
> +  cargoHash = "sha256-7Xfnc91yQiAwAF5fvtiwnELUDb7LJeye3GtXNzYkUo8=";
> +
> +  cargoPatches = [
> +    # resolved in 1.31.2
> +    (fetchpatch {
> +      name = "CVE-2023-28446.patch";
> +      url = "https://github.com/denoland/deno/pull/18108/commits/d2442d27bf5bac5720bdf39341925a8592d5dd71.patch";

please use the merged commit
```suggestion
      url = "https://github.com/denoland/deno/commit/78d430103a8f6931154ddbbe19d36f3b8630286d.patch";
```
