From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lowdown: init at 0.7.2
Date: Thu, 30 Jul 2020 12:20:13 +0000
Message-ID: <94225.rc462955750@nixpkgs.nixlore.dev>
In-Reply-To: <94225.rc462949003@nixpkgs.nixlore.dev>
References: <94225@nixpkgs.nixlore.dev> <94225.rc462949003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94225#discussion_r462955750
X-GitHub-Login: edolstra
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

I used `outputs = [ "out" "dev" ]`, any other outputs are overkill given their sizes. For example, `lib` only contains a static library so it's not useful to have it separate from `dev`.
