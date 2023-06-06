From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.11] ungoogled-chromium: 113.0.5672.126 -> 114.0.5735.90
Date: Tue, 06 Jun 2023 21:10:48 +0000
Message-ID: <236338.rc1220369204@nixpkgs.nixlore.dev>
In-Reply-To: <236338.patch.81c64d41d021@nixpkgs.nixlore.dev>
References: <236338@nixpkgs.nixlore.dev> <236338.patch.81c64d41d021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236338#discussion_r1220369204
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -154,7 +154,6 @@ let
>        curl
>        libepoxy
>        libffi
> -    ] ++ lib.optionals (chromiumVersionAtLeast "114") [

Removing these version checks made sense in the original commit, but in this branch `beta` is still on version 113, so I think we should either leave these checks in or also backport whatever commits bumped `beta`.
