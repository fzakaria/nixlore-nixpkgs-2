From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toybox: unbreak on darwin
Date: Sun, 15 Jan 2023 23:57:06 +0000
Message-ID: <210894.rc1070718119@nixpkgs.nixlore.dev>
In-Reply-To: <210894.rc1070716034@nixpkgs.nixlore.dev>
References: <210894@nixpkgs.nixlore.dev> <210894.rc1070716034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210894#discussion_r1070718119
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12418,7 +12418,9 @@ with pkgs;
>  
>    toxvpn = callPackage ../tools/networking/toxvpn { };
>  
> -  toybox = callPackage ../tools/misc/toybox { };
> +  toybox = darwin.apple_sdk_11_0.callPackage ../tools/misc/toybox {

It is, see https://github.com/NixOS/nixpkgs/commit/25ccd71ff83a1b6e961588ee65c9f18a7c8f0a92.
