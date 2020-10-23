From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redshift-plasma-applet: add patch for compatibility with redshift 1.12 update
Date: Fri, 23 Oct 2020 16:51:53 +0000
Message-ID: <101471.rc511013970@nixpkgs.nixlore.dev>
In-Reply-To: <101471.patch.d274ef1aa4d5@nixpkgs.nixlore.dev>
References: <101471@nixpkgs.nixlore.dev> <101471.patch.d274ef1aa4d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101471#discussion_r511013970
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/redshift-plasma-applet/default.nix b/pkgs/applications/misc/redshift-plasma-applet/default.nix
> @@ -1,24 +1,32 @@
> [...]
>    inherit version;
>  
> -  src = fetchFromGitHub {
> -    owner = "kotelnik";
> -    repo = "plasma-applet-redshift-control";
> -    rev = "v${version}";
> -    sha256 = "122nnbafa596rxdxlfshxk45lzch8c9342bzj7kzrsjkjg0xr9pq";
> +  src = builtins.fetchGit {

Use `fetchgit`. That's why you have an ofborg error.
