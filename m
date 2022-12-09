From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildNpmPackage: patch npm to always use bundled node-gyp
Date: Fri, 09 Dec 2022 02:32:38 +0000
Message-ID: <205232.rc1044033805@nixpkgs.nixlore.dev>
In-Reply-To: <205232.patch.1f0ddf23556a@nixpkgs.nixlore.dev>
References: <205232@nixpkgs.nixlore.dev> <205232.patch.1f0ddf23556a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205232#discussion_r1044033805
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/default.nix b/pkgs/build-support/node/build-npm-package/default.nix
> @@ -37,12 +37,45 @@ let
>      hash = npmDepsHash;
>    };
>  
> +  patchNode =

I'm really not sure how to properly expose this for individual usage with the setup hooks... like, `buildNpmPackage.patchNode`?
