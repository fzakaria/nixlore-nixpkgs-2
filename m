From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix obs-browser
Date: Fri, 11 Jun 2021 15:18:58 +0000
Message-ID: <126505.rc650063247@nixpkgs.nixlore.dev>
In-Reply-To: <126505.rc650059798@nixpkgs.nixlore.dev>
References: <126505@nixpkgs.nixlore.dev> <126505.rc650059798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126505#discussion_r650063247
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
> @@ -53,6 +53,14 @@ in mkDerivation rec {
>      fetchSubmodules = true;
>    };
>  
> +  patches = [
> +    # Lets obs-browser build against CEF 90.1.0+

I tried, they weren't very receptive. Maintainers seem to be of the "we don't accept changes unless you're using specifically an officially supported version of our dependencies" type which is fair enough from a maintenance perspective (especially given that they're probably dealing with gamers most of the time lol) but not one I really wish to support in nixpkgs given that we're dealing with a browser engine here. See https://github.com/obsproject/obs-browser/issues/296 and https://github.com/obsproject/obs-browser/pull/297
