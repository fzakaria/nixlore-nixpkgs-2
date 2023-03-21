From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rootbar: mark broken on darwin
Date: Tue, 21 Mar 2023 07:43:44 +0000
Message-ID: <222294.rc1142985586@nixpkgs.nixlore.dev>
In-Reply-To: <222294.rc1142952432@nixpkgs.nixlore.dev>
References: <222294@nixpkgs.nixlore.dev> <222294.rc1142952432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222294#discussion_r1142985586
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rootbar/default.nix b/pkgs/applications/misc/rootbar/default.nix
> @@ -41,5 +41,6 @@ stdenv.mkDerivation rec {
>      license = licenses.gpl3Plus;
>      maintainers = with maintainers; [ AndersonTorres ];
>      platforms = platforms.unix;
> +    broken = stdenv.isDarwin;

Support for Unix platforms is not automatic: they often require explicit `epoll-shim` support from the package, or one will only encounter errors even when Wayland is available on the platform.
