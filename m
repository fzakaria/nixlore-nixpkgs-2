From: "the-furry-hubofeverything" <the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] blender: implement multiple versions, move to fetchFromGitea
Date: Thu, 26 Oct 2023 21:26:43 +0000
Message-ID: <257780.rc1373833305@nixpkgs.nixlore.dev>
In-Reply-To: <257780.rc1372767064@nixpkgs.nixlore.dev>
References: <257780@nixpkgs.nixlore.dev> <257780.rc1372767064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257780#discussion_r1373833305
X-GitHub-Login: the-furry-hubofeverything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -1,243 +1,54 @@
> [...]
> -    # url taken from the archlinux blender PKGBUILD
> -    url = "https://developer.download.nvidia.com/redist/optix/v7.3/OptiX-7.3.0-Include.zip";
> -    sha256 = "0max1j4822mchj0xpz9lqzh91zkmvsn4py0r174cvqfz8z8ykjk8";
> -  };
> -
> +  versions = lib.importJSON ./versions.json;
> +
> +  latestStable = lib.last (builtins.sort lib.versionOlder (builtins.attrNames versions));

Well, the update script only fetches actively maintained stable versions, and feeds into `blenderVersion.stable`. Maintaining nightly/unstable versions is out of scope.
