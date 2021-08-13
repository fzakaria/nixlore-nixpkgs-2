From: "kidonng" <kidonng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: replace `fetchurl` with `fetchPypi`
Date: Fri, 13 Aug 2021 15:10:21 +0000
Message-ID: <133757.rc688588206@nixpkgs.nixlore.dev>
In-Reply-To: <133757.rc688572895@nixpkgs.nixlore.dev>
References: <133757@nixpkgs.nixlore.dev> <133757.rc688572895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133757#discussion_r688588206
X-GitHub-Login: kidonng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/youtube-dl/default.nix b/pkgs/tools/misc/youtube-dl/default.nix
> @@ -15,13 +15,10 @@
> [...]
> -  # to the latest stable release.
>    version = "2021.06.06";
>  
> -  src = fetchurl {
> -    url = "https://yt-dl.org/downloads/${version}/${pname}-${version}.tar.gz";
> +  src = fetchPypi {
> +    inherit pname version;
>      sha256 = "1hqan9h55x9gfdakw554vic68w9gpvhblchwxlw265zxp56hxjrw";

Yeah the hash is certainly wrong because I have checked the two archives are different. But Nix is not rebuilding things for some reason. I will mark this as draft and try to figure it out.
