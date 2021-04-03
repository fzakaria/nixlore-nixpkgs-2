From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pyturbojpeg: init at 1.4.1
Date: Sat, 03 Apr 2021 16:17:29 +0000
Message-ID: <118407.rc606681775@nixpkgs.nixlore.dev>
In-Reply-To: <118407.patch.990f2778f573@nixpkgs.nixlore.dev>
References: <118407@nixpkgs.nixlore.dev> <118407.patch.990f2778f573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118407#discussion_r606681775
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
> @@ -277,7 +277,7 @@
>      "foscam" = ps: with ps; [ ]; # missing inputs: libpyfoscam
>      "foursquare" = ps: with ps; [ aiohttp-cors ];
>      "free_mobile" = ps: with ps; [ ]; # missing inputs: freesms
> -    "freebox" = ps: with ps; [ aiohttp-cors netdisco zeroconf ]; # missing inputs: freebox-api
> +    "freebox" = ps: with ps; [ aiohttp-cors freebox-api netdisco zeroconf ];

`component-packages` should only add `pyturbojpeg`. Easier to revert if needed. The other two dependencies will be added with the Home Assistant update to 2021.4.X.
