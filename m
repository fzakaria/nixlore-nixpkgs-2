From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.yesod-core: fix build with Darwin sandbox enabled
Date: Fri, 26 May 2023 03:42:39 +0000
Message-ID: <234129.rc1206208991@nixpkgs.nixlore.dev>
In-Reply-To: <234129.patch.217ed5437cc6@nixpkgs.nixlore.dev>
References: <234129@nixpkgs.nixlore.dev> <234129.patch.217ed5437cc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234129#discussion_r1206208991
X-GitHub-Login: cdepillabout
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

@reckenrode Could you do the following things:

- Add a comment above this line in the code why this is needed.
- Rebase this on the `haskell-updates` branch.  We generally ask all Haskell-related PRs to target the `haskell-updates` branch.

---------------------------

Also, could someone that knows Darwin do a reveiw of this PR?  @NixOS/darwin-maintainers
