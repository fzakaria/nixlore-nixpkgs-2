From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Fix GHC not building with musl
Date: Mon, 05 Jul 2021 14:42:36 +0000
Message-ID: <129289.rc663982407@nixpkgs.nixlore.dev>
In-Reply-To: <129289.rc663956747@nixpkgs.nixlore.dev>
References: <129289@nixpkgs.nixlore.dev> <129289.rc663956747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129289#discussion_r663982407
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
> @@ -96,6 +96,16 @@ let
>          writers = testPlatforms.writers;
>        };
>  
> +      # TODO: Currently gets me

> ```diff
> stdenv.hostPlatform.isMusl or false
> ```

@sternenseemann Is the `or false` necessary? Isn't `isMusl` an always-present bool?
