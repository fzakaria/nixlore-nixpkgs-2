From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: get rid of `with lib;` and friends
Date: Fri, 13 Jan 2023 12:45:36 +0000
Message-ID: <209325.rc1069395706@nixpkgs.nixlore.dev>
In-Reply-To: <209325.r1247568821@nixpkgs.nixlore.dev>
References: <209325@nixpkgs.nixlore.dev> <209325.r1247568821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209325#discussion_r1069395706
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-timesyncd.nix b/nixos/tests/systemd-timesyncd.nix
> @@ -11,7 +11,8 @@ in {
>    name = "systemd-timesyncd";
>    nodes = {
>      current = mkVM {};
> -    pre1909 = mkVM ({lib, ... }: with lib; {
> +    pre1909 = mkVM ({lib, ... }:
> +      inherit (lib) mkBefore; in {

I am not sure if this is valid syntax or just the highlighter is having trouble but instead of a let in I suggest to just add ``lib.`` to mkBefore to make the code really easy and simple.
