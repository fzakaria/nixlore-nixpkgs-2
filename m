From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] texlive: create scope
Date: Wed, 23 Aug 2023 19:55:20 +0000
Message-ID: <250416.rc1303478601@nixpkgs.nixlore.dev>
In-Reply-To: <250416.rc1303401927@nixpkgs.nixlore.dev>
References: <250416@nixpkgs.nixlore.dev> <250416.rc1303401927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250416#discussion_r1303478601
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
> @@ -90,11 +90,12 @@ core = stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [
>      pkg-config
> -  ] ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
> +  ] ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform && self.bin.core ? __spliced) [

There are a bunch of derivations with cross self-dependenies (for example vala and guile), but I couldn't find anything that only adds itself if the derivation is spliced.

I'd consider it a non-issue. Maybe doing nothing about it is even better as it might detect actual problems at eval time.
