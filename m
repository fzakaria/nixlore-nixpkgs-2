From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.yesod-core: fix build with Darwin sandbox enabled
Date: Fri, 26 May 2023 03:50:05 +0000
Message-ID: <234129.rc1206211716@nixpkgs.nixlore.dev>
In-Reply-To: <234129.rc1206208991@nixpkgs.nixlore.dev>
References: <234129@nixpkgs.nixlore.dev> <234129.rc1206208991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234129#discussion_r1206211716
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
> @@ -117,6 +117,10 @@ self: super: ({
>  
>    yesod-bin = addBuildDepend darwin.apple_sdk.frameworks.Cocoa super.yesod-bin;
>  
> +  yesod-core = super.yesod-core.overrideAttrs (drv: {
> +    __darwinAllowLocalNetworking = true;

Sure. I’ll also do that for the http2 PR.
