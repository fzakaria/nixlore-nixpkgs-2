From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epgstation: fix build
Date: Fri, 13 May 2022 04:16:42 +0000
Message-ID: <172801.rc871986315@nixpkgs.nixlore.dev>
In-Reply-To: <172801.patch.6a0c84d59493@nixpkgs.nixlore.dev>
References: <172801@nixpkgs.nixlore.dev> <172801.patch.6a0c84d59493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172801#discussion_r871986315
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/epgstation/default.nix b/pkgs/applications/video/epgstation/default.nix
> @@ -49,21 +37,14 @@ let
> [...]
> -    nativeBuildInputs = [
> -      nodejs
> -      workaround-opencollective-buildfailures
> +    nativeBuildInputs = drv.nativeBuildInputs ++ [
>        makeWrapper
> -    ] ++ (with nodePackages; [
> -      node-pre-gyp
> -      node-gyp-build

These were seemingly not picked up by the build. Moving these to `pkgs/development/node-packages/default.nix` fixed the problem.
