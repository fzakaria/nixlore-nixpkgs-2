From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lowdown: init at 0.7.2
Date: Thu, 30 Jul 2020 12:32:16 +0000
Message-ID: <94225.rc462962073@nixpkgs.nixlore.dev>
In-Reply-To: <94225.rc462949003@nixpkgs.nixlore.dev>
References: <94225@nixpkgs.nixlore.dev> <94225.rc462949003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94225#discussion_r462962073
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/lowdown/default.nix b/pkgs/tools/typesetting/lowdown/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +                MANDIR=''${!outputMan}/share/man \
> +                INCLUDEDIR="''${!outputDev}/include" \
> +                LIBDIR="''${!outputLib}/lib"
> +  '';
> +
> +  postInstall = ''
> +    mkdir -p ''${!outputDevman}/share/man
> +    mv ''${!outputMan}/share/man/man3 ''${!outputDevman}/share/man/

Seems sane, but this way all manpages end up in `out`, since a fixup hook moves them there. Might be confusing if the dev docs are shipped with the executables?
