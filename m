From: "ciferkey" <ciferkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: option to enable speech synthesis
Date: Mon, 30 Jan 2023 22:29:07 +0000
Message-ID: <210453.rc1091236031@nixpkgs.nixlore.dev>
In-Reply-To: <210453.rc1071298134@nixpkgs.nixlore.dev>
References: <210453@nixpkgs.nixlore.dev> <210453.rc1071298134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210453#discussion_r1091236031
X-GitHub-Login: ciferkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -82,6 +83,7 @@ let
>              ++ lib.optional sndioSupport sndio
>              ++ lib.optional jackSupport libjack2
>              ++ lib.optional smartcardSupport opensc
> +            ++ lib.optional (cfg.speechSynthesisSupport or false) speechd

I think @SuperSandro2000 might have been suggesting that the default could be moved to the definition of `cfg` 
https://github.com/NixOS/nixpkgs/blob/38072997c52862b4fb6aa42ccf1cf9001fa0edbc/pkgs/applications/networking/browsers/firefox/wrapper.nix#L38
but I agree @sweenu that currently none of the existing defaults are in it:
https://github.com/NixOS/nixpkgs/blob/38072997c52862b4fb6aa42ccf1cf9001fa0edbc/pkgs/applications/networking/browsers/firefox/wrapper.nix#L65-L71

Also OOC since I'm still new to nix, if the defaults were to be moved into the definition would we need to do a merge between `config.${applicationName}` and the defaults? Thanks!
