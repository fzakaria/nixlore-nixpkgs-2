From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octoprint: fix tomli build issue with black
Date: Wed, 13 Apr 2022 18:30:48 +0000
Message-ID: <167718.rc849779251@nixpkgs.nixlore.dev>
In-Reply-To: <167718.rc849736791@nixpkgs.nixlore.dev>
References: <167718@nixpkgs.nixlore.dev> <167718.rc849736791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167718#discussion_r849779251
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/octoprint/default.nix b/pkgs/applications/misc/octoprint/default.nix
> @@ -235,6 +240,7 @@ let
>                #pytestFlagsArray = [ "-W ignore::DeprecationWarning" ];
>                disabledTestPaths = oldAttrs.disabledTestPaths ++ [
>                  "tests/asgi/test_asgi_servers.py"
> +                "tests/test_wsgi_servers.py"

Because it only fails due to the version mix of octoprint.
It won't fail on a normal build, but due to octoprints quirky requirements (due to python2 compatibility), it fails here.
