From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actiona: init at 3.10.2
Date: Sat, 30 Mar 2024 04:54:07 +0000
Message-ID: <256946.rc1545109976@nixpkgs.nixlore.dev>
In-Reply-To: <256946.patch.c669611bf24d@nixpkgs.nixlore.dev>
References: <256946@nixpkgs.nixlore.dev> <256946.patch.c669611bf24d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256946#discussion_r1545109976
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/actiona/default.nix b/pkgs/applications/misc/actiona/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +    qtscript'
> +    qttools
> +    qtx11extras
> +    qtxmlpatterns
> +  ] ++ lib.optional textToSpeechSupport qtspeech;
> +
> +  # RPATH of binary /nix/store/.../bin/... contains a forbidden reference to /build/
> +  cmakeFlags = lib.singleton (lib.cmakeBool "CMAKE_SKIP_BUILD_RPATH" true);

Why not

```suggestion
  cmakeFlags = [ (lib.cmakeBool "CMAKE_SKIP_BUILD_RPATH" true) ];
```

?
