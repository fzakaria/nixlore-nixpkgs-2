From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv.buildApp: make it work with the overridable composeAndroidPackages
Date: Fri, 14 Jul 2023 13:52:31 +0000
Message-ID: <224415.rc1263764179@nixpkgs.nixlore.dev>
In-Reply-To: <224415.patch.5cedb097a0a0@nixpkgs.nixlore.dev>
References: <224415@nixpkgs.nixlore.dev> <224415.patch.5cedb097a0a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224415#discussion_r1263764179
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/build-app.nix b/pkgs/development/mobile/androidenv/build-app.nix
> @@ -9,7 +9,7 @@
>  assert release -> keyStore != null && keyAlias != null && keyStorePassword != null && keyAliasPassword != null;
>  
>  let
> -  androidSdkFormalArgs = builtins.functionArgs composeAndroidPackages;
> +  androidSdkFormalArgs = composeAndroidPackages.__functionArgs or (builtins.functionArgs composeAndroidPackages);

```suggestion
  androidSdkFormalArgs = lib.functionArgs composeAndroidPackages;
```

`lib.functionArgs` does this for us
https://github.com/NixOS/nixpkgs/blob/c9e26d7d3a86e78971ba3588623a9c61d4ffd262/lib/trivial.nix#L434-L443
