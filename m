From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bencode: init at 0.5.0
Date: Sat, 05 Nov 2022 12:26:34 +0000
Message-ID: <199662.rc1014629244@nixpkgs.nixlore.dev>
In-Reply-To: <199662.patch.f9dc0cdf5abf@nixpkgs.nixlore.dev>
References: <199662@nixpkgs.nixlore.dev> <199662.patch.f9dc0cdf5abf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199662#discussion_r1014629244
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

Is there anything useful on this directory, or it is merely created because the upstream developer didn't see it on the cmakefiles?
