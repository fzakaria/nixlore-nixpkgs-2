From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bencode: init at 0.5.0
Date: Sat, 05 Nov 2022 13:27:10 +0000
Message-ID: <199662.rc1014635703@nixpkgs.nixlore.dev>
In-Reply-To: <199662.rc1014629244@nixpkgs.nixlore.dev>
References: <199662@nixpkgs.nixlore.dev> <199662.rc1014629244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199662#discussion_r1014635703
X-GitHub-Login: AndersonTorres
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

I am a bit concerned about this, because AFAIK nixpkgs does not split lib and lib64.
