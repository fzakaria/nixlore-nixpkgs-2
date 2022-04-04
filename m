From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/stage-1-systemd: Implement job scripts
Date: Mon, 04 Apr 2022 10:21:04 +0000
Message-ID: <167153.rc841583693@nixpkgs.nixlore.dev>
In-Reply-To: <167153.rc841563802@nixpkgs.nixlore.dev>
References: <167153@nixpkgs.nixlore.dev> <167153.rc841563802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167153#discussion_r841583693
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-unit-options.nix b/nixos/lib/systemd-unit-options.nix
> @@ -250,7 +250,7 @@ in rec {
>    };
>    stage1CommonUnitOptions = commonUnitOptions;
>  
> -  serviceOptions = { options = {
> +  serviceOptions = { name, config, ... }: { options = {

It's `Options` instead of `Module` now, but that's covered in the other comment I guess.
