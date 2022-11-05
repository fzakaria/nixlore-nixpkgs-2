From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bencode: init at 0.5.0
Date: Sat, 05 Nov 2022 14:01:57 +0000
Message-ID: <199662.rc1014639617@nixpkgs.nixlore.dev>
In-Reply-To: <199662.rc1014629244@nixpkgs.nixlore.dev>
References: <199662@nixpkgs.nixlore.dev> <199662.rc1014629244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199662#discussion_r1014639617
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/bencode/default.nix b/pkgs/development/libraries/bencode/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    substituteInPlace tests/CMakeLists.txt \
> +      --replace "add_subdirectory(cmake_fetch_content)" ""
> +  '';
> +
> +  doCheck = true;
> +
> +  postInstall = ''
> +    rm -rf $out/lib64

My bad, it does actually [break](https://logs.nix.ci/?key=nixos/nixpkgs.199662&attempt_id=1452624c-da55-4657-8555-306299acdc82) but only when the check phase is enabled.
