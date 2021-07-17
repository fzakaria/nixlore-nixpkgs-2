From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix: 56.0.0 -> 59.0.0
Date: Sat, 17 Jul 2021 18:49:50 +0000
Message-ID: <130248.rc671730920@nixpkgs.nixlore.dev>
In-Reply-To: <130248.rc671267270@nixpkgs.nixlore.dev>
References: <130248@nixpkgs.nixlore.dev> <130248.rc671267270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130248#discussion_r671730920
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17409,7 +17409,7 @@ in
>  
>    mkvtoolnix = libsForQt5.callPackage ../applications/video/mkvtoolnix { };
>  
> -  mkvtoolnix-cli = callPackage ../applications/video/mkvtoolnix {
> +  mkvtoolnix-cli = mkvtoolnix.override {

override overrides another package. callPackages is creating a package. Doesn't really make any difference except if you have inputs that changed in the original packages and you want to keep them.
