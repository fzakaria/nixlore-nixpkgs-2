From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lziprecover: init at 1.22
Date: Thu, 20 Jan 2022 01:42:45 +0000
Message-ID: <153478.rc788283998@nixpkgs.nixlore.dev>
In-Reply-To: <153478.patch.8c3f139a9ae9@nixpkgs.nixlore.dev>
References: <153478@nixpkgs.nixlore.dev> <153478.patch.8c3f139a9ae9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153478#discussion_r788283998
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/lziprecover/default.nix b/pkgs/tools/compression/lziprecover/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  };
> +
> +  configureFlags = [
> +    "CPPFLAGS=-DNDEBUG"
> +    "CFLAGS=-O3"
> +    "CXXFLAGS=-O3"
> +  ] ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform)
> +    "CXX=${stdenv.cc.targetPrefix}c++";

Can we apply this uncondtional?
