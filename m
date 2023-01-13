From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: get rid of `with lib;` and friends
Date: Fri, 13 Jan 2023 12:39:33 +0000
Message-ID: <209325.rc1069387527@nixpkgs.nixlore.dev>
In-Reply-To: <209325.r1247568821@nixpkgs.nixlore.dev>
References: <209325@nixpkgs.nixlore.dev> <209325.r1247568821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209325#discussion_r1069387527
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/testing/service-runner.nix b/nixos/modules/testing/service-runner.nix
> @@ -121,7 +122,7 @@ in
>  {
>    options = {
>      systemd.services = mkOption {
> -      type = with types; attrsOf (submodule opts);
> +      type = attrsOf (submodule opts);

This usage of lib is totally fine for me and I see a lot of people doing it when writing modules. IMO we should keep it.
