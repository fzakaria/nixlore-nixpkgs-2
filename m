From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire refactor
Date: Wed, 13 Sep 2023 01:31:13 +0000
Message-ID: <253326.rc1323819818@nixpkgs.nixlore.dev>
In-Reply-To: <253326@nixpkgs.nixlore.dev>
References: <253326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253326#discussion_r1323819818
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
> @@ -71,8 +71,6 @@
>  }:
>  
>  let
> -  mesonEnableFeature = b: if b then "enabled" else "disabled";
> -
>    self = stdenv.mkDerivation rec {

you can drop the entire `let` scope: nothing here makes use of `self` being named.
