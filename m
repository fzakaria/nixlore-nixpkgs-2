From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gnuradioPackages.osmosdr: enable for gnuradio 3.10
Date: Sat, 15 Apr 2023 16:39:35 +0000
Message-ID: <226300.rc1167579664@nixpkgs.nixlore.dev>
In-Reply-To: <226300.patch.a1fb8a399cf4@nixpkgs.nixlore.dev>
References: <226300@nixpkgs.nixlore.dev> <226300.patch.a1fb8a399cf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226300#discussion_r1167579664
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/gnuradio-modules/osmosdr/default.nix b/pkgs/development/gnuradio-modules/osmosdr/default.nix
> @@ -27,24 +29,30 @@ let
> [...]
> +  disabledForGRafter = "3.11";
>  
>    outputs = [ "out" "dev" ];
>  
>    buildInputs = [
> +    libsndfile
>      log4cpp
> +    spdlog

I think that log4cpp should be used only for gnuradio <=3.9 and spdlog for >= 3.10.
It seems that they have replaced log4cpp in 3.10:
https://www.gnuradio.org/news/2022-01-17-gnuradio-v3.10.0.0-release/
