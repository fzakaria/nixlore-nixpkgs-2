From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appgate-sdp: 5.1.2 -> 5.3.2
Date: Fri, 22 Jan 2021 06:26:16 +0000
Message-ID: <110347.rc562413407@nixpkgs.nixlore.dev>
In-Reply-To: <110347.patch.ee73665fa096@nixpkgs.nixlore.dev>
References: <110347@nixpkgs.nixlore.dev> <110347.patch.ee73665fa096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110347#discussion_r562413407
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/appgate-sdp/default.nix b/pkgs/applications/networking/appgate-sdp/default.nix
> @@ -92,11 +96,11 @@ let
> [...]
>    pname = "appgate-sdp";
> -  version = "5.1.2";
> +  version = "5.3.2";
>  
>    src = fetchurl {
> -    url = "https://bin.appgate-sdp.com/5.1/client/appgate-sdp_${version}_amd64.deb";
> -    sha256 = "0v4vfibg1giml3vfz2w7qypqzymvfchi5qm6vfagah2vfbkw7xc2";
> +    url = "https://bin.appgate-sdp.com/${version:0:3}/client/appgate-sdp_${version}_amd64.deb";

This won't work, nix doesn't support substrings like that.

You probably want the following:
```suggestion
    url = "https://bin.appgate-sdp.com/${lib.versions.majorMinor version}/client/appgate-sdp_${version}_amd64.deb";
```
