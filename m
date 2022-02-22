From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nanodbc: init at 2.13.0
Date: Tue, 22 Feb 2022 14:15:50 +0000
Message-ID: <161196.rc811991921@nixpkgs.nixlore.dev>
In-Reply-To: <161196.rc811981731@nixpkgs.nixlore.dev>
References: <161196@nixpkgs.nixlore.dev> <161196.rc811981731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161196#discussion_r811991921
X-GitHub-Login: bzizou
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

done
