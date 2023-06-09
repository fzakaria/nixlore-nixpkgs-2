From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.11] ungoogled-chromium: 113.0.5672.126 -> 114.0.5735.90
Date: Fri, 09 Jun 2023 19:31:47 +0000
Message-ID: <236338.rc1224687948@nixpkgs.nixlore.dev>
In-Reply-To: <236338.rc1220369204@nixpkgs.nixlore.dev>
References: <236338@nixpkgs.nixlore.dev> <236338.rc1220369204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236338#discussion_r1224687948
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -154,7 +154,6 @@ let
>        curl
>        libepoxy
>        libffi
> -    ] ++ lib.optionals (chromiumVersionAtLeast "114") [

Thanks, it should be fine though. Users shouldn't use the beta dev versions on stable NixOS releases anyway since we don't regularly backport those updates. And the newer chromiumBeta version (M115) is currently broken anyway. Let's merge this then as the security fixes for ungoogled-chromium are way more important than the optional chrome{Beta,Dev} builds. Good catch though - thanks for paying attention :)
