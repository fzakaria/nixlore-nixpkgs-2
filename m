From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gem: init at 2020-03-26
Date: Sun, 31 May 2020 17:45:18 +0000
Message-ID: <89192.rc432968551@nixpkgs.nixlore.dev>
In-Reply-To: <89192.patch.8ea4f5dea393@nixpkgs.nixlore.dev>
References: <89192@nixpkgs.nixlore.dev> <89192.patch.8ea4f5dea393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89192#discussion_r432968551
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pd-plugins/gem/default.nix b/pkgs/applications/audio/pd-plugins/gem/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  # https://github.com/umlaeute/Gem/pull/251
> +  patches = [
> +    ./0001-Update-discovery-of-OpenGL-GLU-GLUT-libraries.patch
> +  ];
> +
> +  nativeBuildInputs = [
> +    autoreconfHook
> +    autoconf

You should never need both `autoreconfHook` _and_ `autoconf` + `automake`. The 1st includes the 2 others.
