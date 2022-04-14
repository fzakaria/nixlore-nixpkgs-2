From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octoprint: fix tomli build issue with black
Date: Thu, 14 Apr 2022 08:23:49 +0000
Message-ID: <167718.rc850205140@nixpkgs.nixlore.dev>
In-Reply-To: <167718.rc849736791@nixpkgs.nixlore.dev>
References: <167718@nixpkgs.nixlore.dev> <167718.rc849736791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167718#discussion_r850205140
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/octoprint/default.nix b/pkgs/applications/misc/octoprint/default.nix
> @@ -235,6 +240,7 @@ let
>                #pytestFlagsArray = [ "-W ignore::DeprecationWarning" ];
>                disabledTestPaths = oldAttrs.disabledTestPaths ++ [
>                  "tests/asgi/test_asgi_servers.py"
> +                "tests/test_wsgi_servers.py"

Yes, but the same version mix will be used at runtime right? Does this test failure indicate any issues that a user might see during actual usage?
