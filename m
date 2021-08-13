From: "kidonng" <kidonng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: replace `fetchurl` with `fetchPypi`
Date: Fri, 13 Aug 2021 12:17:17 +0000
Message-ID: <133757.rc688468504@nixpkgs.nixlore.dev>
In-Reply-To: <133757.patch.d44da310ea9b@nixpkgs.nixlore.dev>
References: <133757@nixpkgs.nixlore.dev> <133757.patch.d44da310ea9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133757#discussion_r688468504
X-GitHub-Login: kidonng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/youtube-dl/default.nix b/pkgs/tools/misc/youtube-dl/default.nix
> @@ -20,8 +20,8 @@ buildPythonPackage rec {
>    # to the latest stable release.
>    version = "2021.06.06";
>  
> -  src = fetchurl {
> -    url = "https://yt-dl.org/downloads/${version}/${pname}-${version}.tar.gz";
> +  src = fetchPypi {
> +    inherit pname version;

`pname`: pypi package name is [`youtube_dl`](https://pypi.org/project/youtube_dl/) but it seems `youtube-dl` redirects there
`version`: pypi package version doesn't have leading zero but it will be normalized

~~Thus the two attributes are directly inherited.~~
