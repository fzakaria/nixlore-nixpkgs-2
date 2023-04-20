From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gnuradioPackages.osmosdr: enable for gnuradio 3.10
Date: Thu, 20 Apr 2023 18:25:29 +0000
Message-ID: <226300.rc1172949180@nixpkgs.nixlore.dev>
In-Reply-To: <226300.patch.a1fb8a399cf4@nixpkgs.nixlore.dev>
References: <226300@nixpkgs.nixlore.dev> <226300.patch.a1fb8a399cf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226300#discussion_r1172949180
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/gnuradio-modules/osmosdr/default.nix b/pkgs/development/gnuradio-modules/osmosdr/default.nix
> @@ -27,24 +29,33 @@ let
> [...]
> -  disabledForGRafter = "3.9";
> +  disabledForGRafter = "3.11";
>  
>    outputs = [ "out" "dev" ];
>  
>    buildInputs = [
> +  ] ++ (if (lib.versionAtLeast gnuradio.versionAttr.major "3.10") then [
> +    libsndfile

The build is currently failing for gnuradio 3.9 because libsndfile is only added to gnuradio 3.10. If added to 3.9 as well it compiles fine. 
Also, perhaps libsndfile should be propagated from gnuradio?
