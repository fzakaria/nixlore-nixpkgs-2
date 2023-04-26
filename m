From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsMusl.firefox: fix build
Date: Wed, 26 Apr 2023 08:30:19 +0000
Message-ID: <198773.rc1177531080@nixpkgs.nixlore.dev>
In-Reply-To: <198773.patch.9db75affaed5@nixpkgs.nixlore.dev>
References: <198773@nixpkgs.nixlore.dev> <198773.patch.9db75affaed5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198773#discussion_r1177531080
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -266,6 +273,7 @@ buildStdenv.mkDerivation ({
>      unzip
>      which
>      wrapGAppsHook
> +    gcc.cc.lib

This in _native_ build inputs?  Explaining why would be nice.

And explicitly injecting `gcc.**` seems suspicious by itself; I'd at least try `stdenv.cc.cc.lib` instead.
