From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geogram: init at 1.8.3
Date: Sun, 12 Mar 2023 14:06:00 +0000
Message-ID: <215728.rc1133261971@nixpkgs.nixlore.dev>
In-Reply-To: <215728.rc1132208697@nixpkgs.nixlore.dev>
References: <215728@nixpkgs.nixlore.dev> <215728.rc1132208697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215728#discussion_r1133261971
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/geogram/default.nix b/pkgs/development/libraries/geogram/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +    doxygen
> +  ];
> +
> +  buildInputs = [
> +    zlib
> +  ];
> +
> +  patches = [

The zlib patch is probably not acceptable for upstream as it doesn't provide any fallback path if zlib isn't present. There are ways to provide that using CMake wizardry, but that would be quite a large deviation from the current patch.
Upstream is already looking into improving the bundled library situation: https://github.com/BrunoLevy/geogram/issues/49

The other patch might be upstreamable. I'll look into it.
