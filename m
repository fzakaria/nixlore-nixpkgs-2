From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Chowtapemodel: unstable-2020-12-12 -> 2.10.0
Date: Wed, 08 Dec 2021 11:36:30 +0000
Message-ID: <136762.rc764786755@nixpkgs.nixlore.dev>
In-Reply-To: <136762.rc706410624@nixpkgs.nixlore.dev>
References: <136762@nixpkgs.nixlore.dev> <136762.rc706410624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136762#discussion_r764786755
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/CHOWTapeModel/default.nix b/pkgs/applications/audio/CHOWTapeModel/default.nix
> @@ -1,62 +1,106 @@
> [...]
> +    gcc-unwrapped
>    ];
>  
> -  buildPhase = ''
> -    cd Plugin/
> -    ./build_linux.sh
> -  '';
> +  cmakeFlags = [ "-DCMAKE_AR=${gcc-unwrapped}/bin/gcc-ar"

When I do this, I get lots of linker errors.
Oddly enough, the build output in that case has all 3 flags twice; once with a sensible path to the store, and once without a path, so like this:
```
DCMAKE_AR=ar
```

When I remove these lines all together, I still get the flags with full path, but also the linker errors.
When I put back the original lines (as in the current state of this PR), it all builds just fine.
