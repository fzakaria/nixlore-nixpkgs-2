From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv.mkDerivation: overlay style overridable recursive attributes
Date: Mon, 26 Apr 2021 13:42:51 +0000
Message-ID: <119942.rc620308886@nixpkgs.nixlore.dev>
In-Reply-To: <119942.rc620294711@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev> <119942.rc620294711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942#discussion_r620308886
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hello/default.nix b/pkgs/applications/misc/hello/default.nix
> @@ -23,4 +23,6 @@ stdenv.mkDerivation rec {
>      maintainers = [ maintainers.eelco ];
>      platforms = platforms.all;
>    };
> -}
> +
> +  passthru.tests.run = callPackage ./test.nix { hello = this; };

i see. thanks
