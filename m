From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl-wmbus: init at unstable-2022-05-07
Date: Sat, 18 Mar 2023 13:54:17 +0000
Message-ID: <221814.rc1141023076@nixpkgs.nixlore.dev>
In-Reply-To: <221814.patch.250c4c441462@nixpkgs.nixlore.dev>
References: <221814@nixpkgs.nixlore.dev> <221814.patch.250c4c441462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221814#discussion_r1141023076
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/rtl-wmbus/default.nix b/pkgs/applications/radio/rtl-wmbus/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  preBuild = ''
> +    sed -e s@/usr@@ -i Makefile
> +
> +    sed -e "s@^COMMIT_HASH?=.*\$@COMMIT_HASH=@" -i Makefile
> +    sed -e "s@^TAG?=.*\$@TAG=$version@" -i Makefile
> +    sed -e "s@^BRANCH?=.*\$@BRANCH=master@" -i Makefile
> +    sed -e "s@^CHANGES?=.*\$@CHANGES=@" -i Makefile
> +  '';

```suggestion
  makeFlags = [
    "COMMIT_HASH=${src.rev}"
    "TAG=${version}"
    "BRANCH=unknown"
    "CHANGES=unknown"
  ];

  preBuild = ''
    substituteInPlace Makefile \
      --replace "CC=gcc" "CC?=gcc" \
      --replace "/usr" ""
  '';
```

Since some replaced variables default to their environment value, they can be passed through `makeFlags` and the more common `substituteInPlace` helper can be used instead of sed.
