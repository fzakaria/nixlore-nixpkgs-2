From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paco: use buildGoModule
Date: Fri, 27 Jan 2023 13:33:31 +0000
Message-ID: <212591.rc1088966515@nixpkgs.nixlore.dev>
In-Reply-To: <212591.rc1087223800@nixpkgs.nixlore.dev>
References: <212591@nixpkgs.nixlore.dev> <212591.rc1087223800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212591#discussion_r1088966515
X-GitHub-Login: qbit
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

I see, thanks for the info!

@aaronjheng could you include a link to the upstream pull request for these `buildGoModule` changes you are doing? It would be helpful for reviewers, especially when the patch doesn't match the repo (not the case for this specific PR, but one or two of the others you have submitted were for different module names or repos - which is confusing at best.. suspicious at worst)
