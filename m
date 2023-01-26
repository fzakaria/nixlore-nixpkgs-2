From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paco: use buildGoModule
Date: Thu, 26 Jan 2023 01:45:44 +0000
Message-ID: <212591.rc1087362205@nixpkgs.nixlore.dev>
In-Reply-To: <212591.rc1087223800@nixpkgs.nixlore.dev>
References: <212591@nixpkgs.nixlore.dev> <212591.rc1087223800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212591#discussion_r1087362205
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

Ya, I don't think it makes sense to do this. If the tool is unmaintained but still used, the people that use it can fork and run with it - nixpkgs isn't the right place to maintain a fork.

I am also not sure it makes sense to move off of `buildGoPackage` for these.. Is there a specific reason for it? If so, it should be linked into the PR.
