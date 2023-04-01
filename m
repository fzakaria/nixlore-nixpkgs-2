From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] `__cleanAttrs`: Clean packages that don't expose all internals
Date: Sat, 01 Apr 2023 00:25:38 +0000
Message-ID: <217243.rc1155024652@nixpkgs.nixlore.dev>
In-Reply-To: <217243.patch.c09aa935a123@nixpkgs.nixlore.dev>
References: <217243@nixpkgs.nixlore.dev> <217243.patch.c09aa935a123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217243#discussion_r1155024652
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hello/salve-mundi.nix b/pkgs/applications/misc/hello/salve-mundi.nix
> @@ -0,0 +1,98 @@
> [...]
> +
> +
> +  /* Tidy up the package attributes and make them useful */
> +
> +  __cleanAttrs = true;
> +  passthru.exe = lib.getExe finalAttrs.finalPackage;
> +  # We allow `hello.src` to be used in tests and examples, despite __cleanAttrs
> +  passthru.src = finalAttrs.src;

IMO src should always be passed through. eg you sometimes want to (re-)build it and as I understand it, that would after that no longer be possible which would suck.
