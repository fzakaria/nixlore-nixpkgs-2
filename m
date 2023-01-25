From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paco: use buildGoModule
Date: Wed, 25 Jan 2023 21:57:28 +0000
Message-ID: <212591.rc1087223800@nixpkgs.nixlore.dev>
In-Reply-To: <212591.patch.d0287b2abee4@nixpkgs.nixlore.dev>
References: <212591@nixpkgs.nixlore.dev> <212591.patch.d0287b2abee4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212591#discussion_r1087223800
X-GitHub-Login: wegank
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

Fetching from a pull request doesn't seem right...
