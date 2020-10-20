From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] perlPackages.Linux*: disable on non-Linux platforms
Date: Tue, 20 Oct 2020 14:21:44 +0000
Message-ID: <101122.rc508551789@nixpkgs.nixlore.dev>
In-Reply-To: <101122.rc508457565@nixpkgs.nixlore.dev>
References: <101122@nixpkgs.nixlore.dev> <101122.rc508457565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101122#discussion_r508551789
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -10757,6 +10759,10 @@ let
>        sha256 = "0crlxmaa4lsgdjm5p9ib8rdxiy70qj1s68za3q3v57v8ll6s4hfx";
>      };
>      propagatedBuildInputs = [ commonsense ];
> +
> +    meta = with stdenv.lib; {
> +      platforms = platforms.linux;
> +    };

This is a backport of a fix. New metadata should be added in master and doesn't need backport imo.
