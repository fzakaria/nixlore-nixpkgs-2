From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcfflasher: init at 4.0.3-beta
Date: Tue, 07 Feb 2023 21:04:46 +0000
Message-ID: <215149.rc1099238661@nixpkgs.nixlore.dev>
In-Reply-To: <215149.patch.a5b2cf49b93a@nixpkgs.nixlore.dev>
References: <215149@nixpkgs.nixlore.dev> <215149.patch.a5b2cf49b93a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215149#discussion_r1099238661
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gcfflasher/default.nix b/pkgs/applications/misc/gcfflasher/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    hash = "sha256-m+iDBfsHo+PLYd3K8JaKwhIXcnj+Q8w7gIgmHp+0plk=";
> +  };
> +
> +  nativeBuildInputs = with pkgs; [ gcc pkg-config libgpiod ];
> +
> +  buildPhase = ''
> +    ./build_posix.sh
> +  '';

```suggestion
  buildPhase = ''
    ./build_posix.sh
  '';
```

If you look at the repo root, you can see they have ` CMakeLists.txt`, which indicates cmake usage. Add `cmake` to `nativeBuildInputs` and its hooks should take care of the build.
