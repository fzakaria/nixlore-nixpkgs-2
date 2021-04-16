From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ja2-stracciatella 0.16.1 -> 0.17.0
Date: Fri, 16 Apr 2021 22:21:47 +0000
Message-ID: <119604.rc615149082@nixpkgs.nixlore.dev>
In-Reply-To: <119604.patch.cf8ebdc9c658@nixpkgs.nixlore.dev>
References: <119604@nixpkgs.nixlore.dev> <119604.patch.cf8ebdc9c658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119604#discussion_r615149082
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ja2-stracciatella/default.nix b/pkgs/games/ja2-stracciatella/default.nix
> @@ -1,45 +1,64 @@
> [...]
> +      --replace include/stracciatella ${libstracciatella}/include/stracciatella \
> +      --replace bin/ja2-resource-pack ${libstracciatella}/bin/ja2-resource-pack
> +
> +    # Patch dependencies that are usually loaded by url
> +    substituteInPlace dependencies/lib-string_theory/builder/CMakeLists.txt.in \
> +      --replace ${stringTheoryUrl} file://${stringTheory}
> +    substituteInPlace dependencies/lib-gtest/getter/CMakeLists.txt.in \
> +      --replace ${gtestUrl} file://${gtest}

If the above works then please apply it here, too.
