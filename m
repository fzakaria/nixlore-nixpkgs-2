From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ideamaker: init at 4.0.1
Date: Tue, 01 Dec 2020 00:34:36 +0000
Message-ID: <105520.rc532994927@nixpkgs.nixlore.dev>
In-Reply-To: <105520.patch.b64692dcc667@nixpkgs.nixlore.dev>
References: <105520@nixpkgs.nixlore.dev> <105520.patch.b64692dcc667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105520#discussion_r532994927
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcork/default.nix b/pkgs/development/libraries/libcork/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  # N.B. We disable tests by force, since their build is broken.
> +  postPatch = ''
> +    echo "${version}" > .version-stamp
> +    echo "${version}" > .commit-stamp
> +    sed -i '/add_subdirectory(tests)/d' ./CMakeLists.txt
> +  '';
> +
> +  nativeBuildInputs = [ cmake pkgconfig ];

```suggestion
  nativeBuildInputs = [ cmake pkg-config ];
```
