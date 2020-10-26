From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Fixing some URLs
Date: Mon, 26 Oct 2020 01:33:59 +0000
Message-ID: <101569.rc511680939@nixpkgs.nixlore.dev>
In-Reply-To: <101569.patch.6bc2bf412c7f@nixpkgs.nixlore.dev>
References: <101569@nixpkgs.nixlore.dev> <101569.patch.6bc2bf412c7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101569#discussion_r511680939
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/atomicparsley/default.nix b/pkgs/tools/video/atomicparsley/default.nix
> @@ -1,39 +1,29 @@
> [...]
> -    # AC_FUNC_MALLOC is broken on cross builds.
> -    "ac_cv_func_malloc_0_nonnull=yes"
> -    "ac_cv_func_realloc_0_nonnull=yes"
> -  ];
> -
> -  installPhase = "install -D AtomicParsley $out/bin/AtomicParsley";
> +  installPhase = ''
> +    install -D AtomicParsley $out/bin/AtomicParsley

When overriding `installPhase`, you should also provide `runHook preInstall` and `runHook postInstall`.
