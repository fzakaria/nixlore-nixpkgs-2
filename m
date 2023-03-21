From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rootbar: mark broken on darwin
Date: Tue, 21 Mar 2023 07:29:15 +0000
Message-ID: <222294.rc1142974616@nixpkgs.nixlore.dev>
In-Reply-To: <222294.rc1142952432@nixpkgs.nixlore.dev>
References: <222294@nixpkgs.nixlore.dev> <222294.rc1142952432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222294#discussion_r1142974616
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rootbar/default.nix b/pkgs/applications/misc/rootbar/default.nix
> @@ -41,5 +41,6 @@ stdenv.mkDerivation rec {
>      license = licenses.gpl3Plus;
>      maintainers = with maintainers; [ AndersonTorres ];
>      platforms = platforms.unix;
> +    broken = stdenv.isDarwin;

Not quite, because of https://docs.freebsd.org/en/books/handbook/wayland/ and probably others. It is actually only Darwin that's an odd one out.
And we still can't reuse wayland platforms becuase of wayland-scanner.
