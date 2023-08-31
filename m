From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swc: 0.91.19 -> 0.91.67
Date: Thu, 31 Aug 2023 16:01:23 +0000
Message-ID: <252534.rc1311859543@nixpkgs.nixlore.dev>
In-Reply-To: <252534.patch.15b50c891310@nixpkgs.nixlore.dev>
References: <252534@nixpkgs.nixlore.dev> <252534.patch.15b50c891310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252534#discussion_r1311859543
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/swc/default.nix b/pkgs/development/tools/swc/default.nix
> @@ -5,15 +5,18 @@
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "swc";
> -  version = "0.91.19";
> +  version = "0.91.67";
> +
> +  # swc depends on nightly features
> +  RUSTC_BOOTSTRAP = 1;

```suggestion
env = {
  RUSTC_BOOTSTRAP = 1;
  };
```
