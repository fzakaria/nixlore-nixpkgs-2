From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gccgo: fix build
Date: Thu, 27 Apr 2023 20:35:59 +0000
Message-ID: <228473.rc1179651591@nixpkgs.nixlore.dev>
In-Reply-To: <228473.patch.5378f9a6c2d0@nixpkgs.nixlore.dev>
References: <228473@nixpkgs.nixlore.dev> <228473.patch.5378f9a6c2d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228473#discussion_r1179651591
X-GitHub-Login: ghost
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

Why was this particular line added?

The other line is definitely needed; thank you for adding that one.

But this line is already wrapped in a `lib.optionalAttrs`, and (unless I made a mistake) if you expand out the definition of `enableLibGccOutput` this conditional is never false when the enclosing conditional is true.

Running a build now to see if this conditional can be dropped.
