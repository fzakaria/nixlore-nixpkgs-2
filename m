From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] google-cloud-sdk: add support for components
Date: Mon, 22 Aug 2022 09:58:44 +0000
Message-ID: <187793.rc951245892@nixpkgs.nixlore.dev>
In-Reply-To: <187793.patch.1d3dbb45f261@nixpkgs.nixlore.dev>
References: <187793@nixpkgs.nixlore.dev> <187793.patch.1d3dbb45f261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187793#discussion_r951245892
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/google-cloud-sdk/default.nix b/pkgs/tools/admin/google-cloud-sdk/default.nix
> @@ -21,6 +21,12 @@ let
>    sources = system:
>      data.googleCloudSdkPkgs.${system} or (throw "Unsupported system: ${system}");
>  
> +  components = callPackage ./components.nix {
> +    snapshotPath = builtins.fetchurl data.googleCloudSdkPkgs.components;

```suggestion
    snapshotPath = builtins.fetchurl data.googleCloudSdkPkgs.components;
```
Move the components JSON into this repo. You'll find that Hydra doesn't allow to use `builtins.fetchurl` or IFD.
