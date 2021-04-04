From: "aaschmid" <aaschmid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rmlint: darwin.support
Date: Sun, 04 Apr 2021 18:47:54 +0000
Message-ID: <118461.rc606839545@nixpkgs.nixlore.dev>
In-Reply-To: <118461.rc606835591@nixpkgs.nixlore.dev>
References: <118461@nixpkgs.nixlore.dev> <118461.rc606835591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118461#discussion_r606839545
X-GitHub-Login: aaschmid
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

Are you sure? This would change the semantics, as `withGui` defaults to `false`  for `linux` and now it will default to `true` for non-`darwin` `unix`...
