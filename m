From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] uasm: fix compilation on darwin; _7zz: cross-compilation fixes
Date: Tue, 19 Apr 2022 08:44:57 +0000
Message-ID: <169232.rc852766547@nixpkgs.nixlore.dev>
In-Reply-To: <169232.rc852733732@nixpkgs.nixlore.dev>
References: <169232@nixpkgs.nixlore.dev> <169232.rc852733732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169232#discussion_r852766547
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

> Is there a reason "CC=${stdenv.cc.targetPrefix}cc" etc isn't just default stdenv behavior in nixpkgs if it's used so often?

No idea.

I would assume that this was something that they eventually decided it was a good idea, but turning by default would break tons of things. But I am only assuming this, I have no idea if this is true or not.
