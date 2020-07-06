From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fdupes: 1.6.1 -> 2.1.1
Date: Mon, 06 Jul 2020 05:33:55 +0000
Message-ID: <92314.rc449992079@nixpkgs.nixlore.dev>
In-Reply-To: <92314.patch.f7c4c5cf98e2@nixpkgs.nixlore.dev>
References: <92314@nixpkgs.nixlore.dev> <92314.patch.f7c4c5cf98e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92314#discussion_r449992079
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fdupes/default.nix b/pkgs/tools/misc/fdupes/default.nix
> @@ -1,17 +1,21 @@
> [...]
>      repo  = "fdupes";
>      rev   = "v${version}";
> -    sha256 = "19b6vqblddaw8ccw4sn0qsqzbswlhrz8ia6n4m3hymvcxn8skpz9";
> +    sha256 = "1c5hv7vkfxsii1qafhsynzp9zkwim47xkpk27sy64qdsjnhysdak";
>    };
>  
> -  makeFlags = [ "PREFIX=$(out)" ];
> +  nativeBuildInputs = [ autoreconfHook autoconf automake ncurses pcre2 ];

```suggestion
  nativeBuildInputs = [ autoreconfHook ];
  
  buildInputs = [ ncurses pcre2 ];
```

`autoconf` and `automake` can go. `ncurses` and `pcre2` should be `buildInputs`.
