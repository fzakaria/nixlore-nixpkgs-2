From: "Netruk44" <Netruk44@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openmw: darwin support
Date: Sun, 12 Mar 2023 22:50:13 +0000
Message-ID: <220750.rc1133336480@nixpkgs.nixlore.dev>
In-Reply-To: <220750.rc1133267010@nixpkgs.nixlore.dev>
References: <220750@nixpkgs.nixlore.dev> <220750.rc1133267010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220750#discussion_r1133336480
X-GitHub-Login: Netruk44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openmw/default.nix b/pkgs/games/openmw/default.nix
> @@ -27,6 +29,14 @@ let
>          rev = "bbe61c3bc510a4f5bb4aea21cce506519c2d24e6";
>          sha256 = "sha256-t3smLqstp7wWfi9HXJoBCek+3acqt/ySBYF8RJOG6Mo=";
>        };
> +      patches = lib.optionals stdenv.isDarwin [

Most of the changes the patch makes are in areas under an `if(APPLE)` check, so it should be fine. I ran an x86_64 build with the patch and it worked, so I'll make the change.
