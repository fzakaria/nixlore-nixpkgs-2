From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gap: 4.11.1 -> 4.12.1
Date: Fri, 14 Oct 2022 22:07:34 +0000
Message-ID: <192548.rc996188674@nixpkgs.nixlore.dev>
In-Reply-To: <192548.rc996072861@nixpkgs.nixlore.dev>
References: <192548@nixpkgs.nixlore.dev> <192548.rc996072861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192548#discussion_r996188674
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/gap/default.nix b/pkgs/applications/science/math/gap/default.nix
> @@ -80,12 +93,18 @@ stdenv.mkDerivation rec {
>    ];
>  
>    nativeBuildInputs = [
> +    autoconf # TODO: try removing after updating

I just tested the aforementioned PR and unfortunately it does not fix the problem (sorry, I would have reported it upstream otherwise). Line 194 is the last line from the following rule:
```
gen/pkgconfig.h: gen/pkgconfig.h.stamp
        @if test ! -f $@; then rm -f $<; else :; fi
        @if test ! -f $@; then $(MAKE) $<; else :; fi
```
