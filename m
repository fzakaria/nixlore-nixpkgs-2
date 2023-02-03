From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spice: 0.15.0 -> 0.15.1
Date: Fri, 03 Feb 2023 18:11:59 +0000
Message-ID: <214385.rc1096107242@nixpkgs.nixlore.dev>
In-Reply-To: <214385.rc1095980704@nixpkgs.nixlore.dev>
References: <214385@nixpkgs.nixlore.dev> <214385.rc1095980704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214385#discussion_r1096107242
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/spice/default.nix b/pkgs/development/libraries/spice/default.nix
> @@ -37,11 +38,15 @@ in
> [...]
>    pname = "spice";
> -  version = "0.15.0";
> +  version = "0.15.1";
>  
> -  src = fetchurl {
> -    url = "https://www.spice-space.org/download/releases/spice-server/${pname}-${version}.tar.bz2";
> -    sha256 = "1xd0xffw0g5vvwbq4ksmm3jjfq45f9dw20xpmi82g1fj9f7wy85k";
> +  src = fetchFromGitLab {

As long as upstream recommends the use of tarball, the tarball will be the better tested variant.

Also Freedesktop GitLab server is frequently down so tarballs might be more reliable on that front. Even when most of the time we will have it cached.
