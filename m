From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scream: 3.4 -> 3.6
Date: Mon, 12 Apr 2021 04:00:30 +0000
Message-ID: <99414.rc611313393@nixpkgs.nixlore.dev>
In-Reply-To: <99414.rc611259190@nixpkgs.nixlore.dev>
References: <99414@nixpkgs.nixlore.dev> <99414.rc611259190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99414#discussion_r611313393
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8060,8 +8060,9 @@ in
>  
>    scmpuff = callPackage ../applications/version-management/git-and-tools/scmpuff { };
>  
> -  scream-receivers = callPackage ../misc/scream-receivers {
> +  scream = callPackage ../applications/audio/scream {
>      pulseSupport = config.pulseaudio or false;

Looking at other packages, `config.pulseaudio or stdenv.isLinux` is more common and sensical, so changed to that.
