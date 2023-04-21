From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gnuradioPackages.osmosdr: enable for gnuradio 3.10
Date: Fri, 21 Apr 2023 09:58:25 +0000
Message-ID: <226300.rc1173584412@nixpkgs.nixlore.dev>
In-Reply-To: <226300.rc1172949180@nixpkgs.nixlore.dev>
References: <226300@nixpkgs.nixlore.dev> <226300.rc1172949180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226300#discussion_r1173584412
X-GitHub-Login: doronbehar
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

Thanks for noticing this issue, I missed @jiegec's build failure reports. Regarding `log4cpp` and `spdlog` it's sort of justified to propagate it, but I still tend to not do it. As for `libsndfile`, I'm rather sure it's not needed on almost all `gnuradioPackages`. I did change that conditional to depend upon whether gnuradio has the `gr-blocks` feature compiled into it.
