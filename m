From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _7zz: 22.01 -> 23.01
Date: Thu, 17 Aug 2023 15:09:29 +0000
Message-ID: <249665.rc1297365465@nixpkgs.nixlore.dev>
In-Reply-To: <249665.rc1296946661@nixpkgs.nixlore.dev>
References: <249665@nixpkgs.nixlore.dev> <249665.rc1296946661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249665#discussion_r1297365465
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/7zz/default.nix b/pkgs/tools/archivers/7zz/default.nix
> @@ -110,18 +108,18 @@ stdenv.mkDerivation rec {
>      };
>    };
>  
> -  meta = with lib; {

common is **completely** relevant to maintaining a codebase with fellow contributors

And what do you mean unnecessary. Removing this with requires 4 references to `lib.` when it could just be left as it is.

If having to write out 4 copies of `lib.` is fine why is `with` allowed for `maintainers` when it's "unnecessary" you can just do

`maintainers = [ lib.maintainers.anna328p lib.maintainers.eclairevoyant lib.maintainers.jk lib.maintainers.peterhoeg ];`


The downside to `with` are that there's no clarity as to where the value came from when there are multiple, but that's the only `with` up to that point so completely fine
