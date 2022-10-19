From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rnnoise-plugin: 0.91 -> 1.03
Date: Wed, 19 Oct 2022 21:36:23 +0000
Message-ID: <195715.rc999955846@nixpkgs.nixlore.dev>
In-Reply-To: <195715.patch.dfcb1937b11c@nixpkgs.nixlore.dev>
References: <195715@nixpkgs.nixlore.dev> <195715.patch.dfcb1937b11c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195715#discussion_r999955846
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10806,7 +10806,11 @@ with pkgs;
>  
>    rnnoise = callPackage ../development/libraries/rnnoise { };
>  
> -  rnnoise-plugin = callPackage ../development/libraries/rnnoise-plugin {};
> +  rnnoise-plugin = callPackage ../development/libraries/rnnoise-plugin {
> +    # Use `apple_sdk_11_0` because `apple_sdk.libs` does not provide `simd`

```suggestion
  # Use `apple_sdk_11_0` because `apple_sdk.libs` does not provide `simd`
  rnnoise-plugin = darwin.apple_sdk_11_0.callPackage ../development/libraries/rnnoise-plugin {
```

This must be used
