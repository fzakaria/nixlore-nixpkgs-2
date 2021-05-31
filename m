From: "a12l" <a12l@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce Arcan
Date: Mon, 31 May 2021 09:37:49 +0000
Message-ID: <123287.rc642357413@nixpkgs.nixlore.dev>
In-Reply-To: <123287.rc642105557@nixpkgs.nixlore.dev>
References: <123287@nixpkgs.nixlore.dev> <123287.rc642105557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123287#discussion_r642357413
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

And why do I need to remove the debugging extras? It seems tedious that one should have to write out all things just to debug Arcan. Why isn't my solution acceptable?
