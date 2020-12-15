From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnuradio.pkgs: init + 3.8 -> 3.9
Date: Tue, 15 Dec 2020 11:40:57 +0000
Message-ID: <106599.rc543271876@nixpkgs.nixlore.dev>
In-Reply-To: <106599.rc543173366@nixpkgs.nixlore.dev>
References: <106599@nixpkgs.nixlore.dev> <106599.rc543173366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106599#discussion_r543271876
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/gnuradio/pkgs/srcs.nix b/pkgs/applications/radio/gnuradio/pkgs/srcs.nix
> @@ -0,0 +1,112 @@
> +{ lib
> +, ver
> +, pkgs
> +}:
> +
> +let
> +  knownSrcs = {

Our situation is a bit different. We want to have gnuradio plugins compiled for different gnuradio versions, but all of the upstream authors of these plugins had to release new versions that should work with gr-3.8. In contrast to many python packages authors, they didn't release these versions in a manner compatible with both 3.8 and 3.7 at the same time. Look at the end of `./pkgs/srcs.nix` to see how we "disable" certain plugins for certain gnuradio packages.
