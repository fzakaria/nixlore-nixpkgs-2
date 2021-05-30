From: "a12l" <a12l@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce Arcan
Date: Sun, 30 May 2021 21:27:24 +0000
Message-ID: <123287.rc642130680@nixpkgs.nixlore.dev>
In-Reply-To: <123287.rc642105557@nixpkgs.nixlore.dev>
References: <123287@nixpkgs.nixlore.dev> <123287.rc642105557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123287#discussion_r642130680
X-GitHub-Login: a12l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arcan/default.nix b/pkgs/development/libraries/arcan/default.nix
> @@ -0,0 +1,189 @@
> [...]
> +  ] ++ lib.optionals debugging [
> +    "-DCMAKE_BUILD_TYPE=Debug"
> +  ];
> +
> +  hardeningDisable = [
> +    "format"
> +  ] ++ lib.optionals debugging [
> +    "fortify"

Arcan's debugbuild doesn't build if fortification isn't removed.
