From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnuradio.pkgs: init + 3.8 -> 3.9
Date: Tue, 15 Dec 2020 09:05:01 +0000
Message-ID: <106599.rc543165197@nixpkgs.nixlore.dev>
In-Reply-To: <106599@nixpkgs.nixlore.dev>
References: <106599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106599#discussion_r543165197
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/gnuradio/pkgs/default.nix b/pkgs/applications/radio/gnuradio/pkgs/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +let
> +  srcs = import ./srcs.nix {
> +    inherit pkgs lib;
> +    ver = unwrapped.versionAttr.major;
> +  };
> +in
> +  # lib.genAttrs (builtins.attrNames srcs)
> +  # (name: callPackage ./${name}.nix {

I wonder whether it's possible to do this..
