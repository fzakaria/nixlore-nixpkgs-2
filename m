From: "kamchatskiy" <kamchatskiy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zipalign
Date: Sat, 11 May 2024 22:10:48 +0000
Message-ID: <215861.c2106042840@nixpkgs.nixlore.dev>
In-Reply-To: <215861@nixpkgs.nixlore.dev>
References: <215861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215861#issuecomment-2106042840
X-GitHub-Login: kamchatskiy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Zipalign can already be used with the following code:
> 
> ```nix
> pkgs = import nixpkgs {
>     inherit system;
>     config = {
>         android_sdk.accept_license = true;
>      };
> };
> buildToolsVersion = "33.0.2";
> androidComposition = pkgs.androidenv.composeAndroidPackages {
>     buildToolsVersions = [ buildToolsVersion ];
> };
> zipAlignPath = "${androidComposition.androidsdk}/libexec/android-sdk/build-tools/${buildToolsVersion}/zipalign";
> ```

This code should be placed in /etc/nixos/configuration.nix?
