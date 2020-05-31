From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gem: init at 2020-03-26
Date: Sun, 31 May 2020 18:56:18 +0000
Message-ID: <89192.rc432974037@nixpkgs.nixlore.dev>
In-Reply-To: <89192.rc432972941@nixpkgs.nixlore.dev>
References: <89192@nixpkgs.nixlore.dev> <89192.rc432972941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89192#discussion_r432974037
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pd-plugins/gem/default.nix b/pkgs/applications/audio/pd-plugins/gem/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +      sha256 = "0gkzxv80rgg8lgp9av5qp6xng3ldhnbjz9d6r7ym784fw8yx41yj";
> +    })
> +  ];
> +
> +  nativeBuildInputs = [
> +    autoreconfHook
> +    pkgconfig
> +    puredata

Well the question is: whether it is a "build time _only_" dependency or a runtime dependency. The fact that it isn't linked "hardly" (as one might decide with `ldd`) doesn't mean that it's not a runtime dependency.

Since `puredata` will presumably be used on the machine that will _run_ `gem`, I'd conclude it should belong to `buildInputs`.
