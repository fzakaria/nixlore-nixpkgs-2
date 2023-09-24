From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actiona: init at 3.10.2
Date: Sun, 24 Sep 2023 04:00:50 +0000
Message-ID: <256946.rc1335097386@nixpkgs.nixlore.dev>
In-Reply-To: <256946.patch.c669611bf24d@nixpkgs.nixlore.dev>
References: <256946@nixpkgs.nixlore.dev> <256946.patch.c669611bf24d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256946#discussion_r1335097386
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/actiona/default.nix b/pkgs/applications/misc/actiona/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +  cmakeFlags = [
> +    # RPATH of binary /nix/store/.../bin/... contains a forbidden reference to /build/
> +    "-DCMAKE_SKIP_BUILD_RPATH=ON"
> +  ];
> +
> +  # udev is used by the system-actionpack
> +  NIX_LDFLAGS = "-ludev";

```suggestion
  env.NIX_LDFLAGS = "-ludev";
```
