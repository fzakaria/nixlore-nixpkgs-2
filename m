From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actiona: init at 3.10.2
Date: Sun, 21 Jan 2024 13:53:20 +0000
Message-ID: <256946.rc1460894083@nixpkgs.nixlore.dev>
In-Reply-To: <256946.patch.c669611bf24d@nixpkgs.nixlore.dev>
References: <256946@nixpkgs.nixlore.dev> <256946.patch.c669611bf24d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256946#discussion_r1460894083
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/actiona/default.nix b/pkgs/applications/misc/actiona/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +    qttools
> +    qtx11extras
> +    qtxmlpatterns
> +  ] ++ lib.optional textToSpeechSupport qtspeech;
> +
> +  cmakeFlags = [
> +    # RPATH of binary /nix/store/.../bin/... contains a forbidden reference to /build/
> +    "-DCMAKE_SKIP_BUILD_RPATH=ON"

```suggestion
    (lib.cmakeBool "CMAKE_SKIP_BUILD_RPATH" false)
```
