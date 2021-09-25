From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: use libiconv on Darwin
Date: Sat, 25 Sep 2021 19:06:48 +0000
Message-ID: <137870.rc716085862@nixpkgs.nixlore.dev>
In-Reply-To: <137870.rc710488323@nixpkgs.nixlore.dev>
References: <137870@nixpkgs.nixlore.dev> <137870.rc710488323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137870#discussion_r716085862
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17759,6 +17759,7 @@ with pkgs;
>  
>    libxml2 = callPackage ../development/libraries/libxml2 {
>      python = python3;
> +    inherit (darwin) libiconv;

This is fairly commonly used in `all-packages.nix` for cases where the dependency is only used on Darwin, I figured it's a little clearer this way rather than relying on the conditional/stubbed-out package (iconv is part of glibc). Maybe the other cases should be changed too though? I'm not aware of any particular standard one way or the other for this.
