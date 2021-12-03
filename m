From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-watcom-v2: init at unstable 2021-11-30
Date: Fri, 03 Dec 2021 13:11:02 +0000
Message-ID: <124000.rc761920653@nixpkgs.nixlore.dev>
In-Reply-To: <124000.rc761768678@nixpkgs.nixlore.dev>
References: <124000@nixpkgs.nixlore.dev> <124000.rc761768678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124000#discussion_r761920653
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/open-watcom/bin.nix b/pkgs/development/compilers/open-watcom/bin.nix
> @@ -87,6 +87,7 @@ in
>  stdenvNoCC.mkDerivation rec {
>    pname = "open-watcom-bin";
>    version = "1.9";
> +  name = "${pname}-unwrapped-${version}";

I use this `pname` in the wrapper to construct the `unwrapped`-less name independent of which one was passed in (1.9 or v2), I adapted this from the way [firefox-unwrapped](https://github.com/NixOS/nixpkgs/blob/0f115f6c46f5428749b061aa4155e3b04742c1ae/pkgs/applications/networking/browsers/firefox/common.nix#L127) does its multi-package wrapping.
