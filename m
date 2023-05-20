From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cbqn: 0.2.0 -> 0.3.0
Date: Sat, 20 May 2023 21:47:38 +0000
Message-ID: <232821.rc1199664094@nixpkgs.nixlore.dev>
In-Reply-To: <232821.patch.8e3839b13ee7@nixpkgs.nixlore.dev>
References: <232821@nixpkgs.nixlore.dev> <232821.patch.8e3839b13ee7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232821#discussion_r1199664094
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/bqn/cbqn/default.nix b/pkgs/development/interpreters/bqn/cbqn/default.nix
> @@ -54,8 +54,11 @@ stdenv.mkDerivation rec {
>  
>    buildFlags = [
>      # interpreter binary
> -    (lib.flatten (if enableSingeli then ["o3n-singeli" "f='-mavx2'"] else ["o3"]))
> +    "o3"
> +    "notui=1" # display build progress in a plain-text format

Without this, what would happen?
