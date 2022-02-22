From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nanodbc: init at 2.13.0
Date: Tue, 22 Feb 2022 14:06:38 +0000
Message-ID: <161196.rc811981731@nixpkgs.nixlore.dev>
In-Reply-To: <161196.patch.7543524f9cae@nixpkgs.nixlore.dev>
References: <161196@nixpkgs.nixlore.dev> <161196.patch.7543524f9cae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161196#discussion_r811981731
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nanodbc/default.nix b/pkgs/development/libraries/nanodbc/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  else
> +    [ "-DBUILD_SHARED_LIBS=ON" ];
> +
> +  # fix compilation on macOS
> +  # https://github.com/nanodbc/nanodbc/issues/274
> +  # remove after the next version update
> +  postUnpack = if stdenv.isDarwin then ''
> +    mv $sourceRoot/VERSION $sourceRoot/VERSION.txt

You need to add this as well:
```
    substituteInPlace $sourceRoot/CMakeLists.txt \
       --replace 'file(STRINGS VERSION' 'file(STRINGS VERSION.txt'
```
