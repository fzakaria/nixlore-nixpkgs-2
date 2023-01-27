From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paco: use buildGoModule
Date: Fri, 27 Jan 2023 12:16:16 +0000
Message-ID: <212591.rc1088897460@nixpkgs.nixlore.dev>
In-Reply-To: <212591.rc1087223800@nixpkgs.nixlore.dev>
References: <212591@nixpkgs.nixlore.dev> <212591.rc1087223800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212591#discussion_r1088897460
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/paco/default.nix b/pkgs/development/compilers/paco/default.nix
> @@ -1,18 +1,29 @@
> [...]
> -  goPackagePath = "github.com/pacolang/paco";
> -  goDeps = ./deps.nix;
> +  vendorHash = "sha256-J0TKp1df5IWq3Irlzf1lvhWlXnP//MsVqs9M8TtEraw=";
> +
> +  patches = [
> +    # Set correct package path in go.mod
> +    (fetchpatch {
> +      url = "https://github.com/pacolang/paco/pull/1/commits/886f0407e94418d34c7e062c6857834aea3c99ac.patch";

We are fetching commits from pull requests all the time especially when we just upstreamed a fix. As long as you don't append patch to ``pull/X`` and end up on patch-diff.githubusercontent.com which changes when the PR is updated, that is totally fine to do.

We sometimes maintain a fork and replace the original package with it. Especially for ecosystems which break over time this is necessary to unbreak the package and reduce required maintenance. 

We don't necessarily need to move package of buildGoPackage right now. Not sure if there is an issue for that but I didn't search for one.
