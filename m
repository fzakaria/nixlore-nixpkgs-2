From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gccgo: fix build
Date: Thu, 27 Apr 2023 21:05:39 +0000
Message-ID: <228473.rc1179682720@nixpkgs.nixlore.dev>
In-Reply-To: <228473.rc1179651591@nixpkgs.nixlore.dev>
References: <228473@nixpkgs.nixlore.dev> <228473.rc1179651591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228473#discussion_r1179682720
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/libgcc.nix b/pkgs/development/compilers/gcc/common/libgcc.nix
> @@ -12,7 +12,7 @@ in
>    outputs = previousAttrs.outputs ++ lib.optionals enableLibGccOutput [ "libgcc" ];
>    # This is a separate phase because gcc assembles its phase scripts
>    # in bash instead of nix (we should fix that).
> -  preFixupPhases = (previousAttrs.preFixupPhases or []) ++ [ "preFixupLibGccPhase" ];
> +  preFixupPhases = (previousAttrs.preFixupPhases or []) ++ lib.optionals ((!langC) || enableLibGccOutput) [ "preFixupLibGccPhase" ];

This is added to avoid `preFixupLibGccPhase` being empty. `(!langC) || enableLibGccOutput` should be false here, since `langJit` is true for `gccgo`.
