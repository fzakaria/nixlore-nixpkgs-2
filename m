From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: Add `meta.pkgConfigModules` to a few packages
Date: Tue, 07 Feb 2023 13:31:16 +0000
Message-ID: <215056.rc1098663093@nixpkgs.nixlore.dev>
In-Reply-To: <215056.rc1098581087@nixpkgs.nixlore.dev>
References: <215056@nixpkgs.nixlore.dev> <215056.rc1098581087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215056#discussion_r1098663093
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libappindicator/default.nix b/pkgs/development/libraries/libappindicator/default.nix
> @@ -54,11 +55,17 @@ stdenv.mkDerivation {
> [...]
>    meta = with lib; {
>      description = "A library to allow applications to export a menu into the Unity Menu bar";
>      homepage = "https://launchpad.net/libappindicator";
>      license = with licenses; [ lgpl21 lgpl3 ];
> +    pkgConfigModules = {
> +      "2" = [ "appindicator-0.1" ];
> +      "3" = [ "appindicator3-0.1" ];
> +    }.${gtkVersion};

See the `if gtkVersion == "2"` above. That is not correct if there are other options.
