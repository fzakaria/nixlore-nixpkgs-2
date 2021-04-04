From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rmlint: darwin.support
Date: Sun, 04 Apr 2021 18:10:49 +0000
Message-ID: <118461.rc606835591@nixpkgs.nixlore.dev>
In-Reply-To: <118461.patch.b0a1a0880042@nixpkgs.nixlore.dev>
References: <118461@nixpkgs.nixlore.dev> <118461.patch.b0a1a0880042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118461#discussion_r606835591
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/rmlint/default.nix b/pkgs/tools/misc/rmlint/default.nix
> @@ -18,6 +18,8 @@
>  , wrapGAppsHook
>  , withGui ? false }:
>  
> +assert withGui -> !stdenv.isDarwin;
> +

```suggestion
, withGui ? !stdenv.isDarwin }:

```
