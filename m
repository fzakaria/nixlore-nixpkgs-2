From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] uasm: fix compilation on darwin; _7zz: cross-compilation fixes
Date: Tue, 19 Apr 2022 08:50:47 +0000
Message-ID: <169232.rc852774223@nixpkgs.nixlore.dev>
In-Reply-To: <169232.rc852733732@nixpkgs.nixlore.dev>
References: <169232@nixpkgs.nixlore.dev> <169232.rc852733732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169232#discussion_r852774223
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/7zz/default.nix b/pkgs/tools/archivers/7zz/default.nix
> @@ -50,6 +54,10 @@ stdenv.mkDerivation rec {
>    sourceRoot = "CPP/7zip/Bundles/Alone2";
>  
>    makeFlags =
> +    [
> +      "CC=${stdenv.cc.targetPrefix}cc"

> I guess we could do "CROSS_COMPILE=${stdenv.cc.targetPrefix}"? but then we might also want to turn it on only for cross compiling?

If you do want to use it instead for some reason (since it has this flag maybe upstream may use it for something else in the future), I think we can do this change. No need to set it conditionally though, if there is no cross compilation happening `stdenv.cc.targetPrefix` will be set to empty string.
