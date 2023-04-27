From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gccgo: fix build
Date: Thu, 27 Apr 2023 21:31:31 +0000
Message-ID: <228473.rc1179700891@nixpkgs.nixlore.dev>
In-Reply-To: <228473.rc1179651591@nixpkgs.nixlore.dev>
References: <228473@nixpkgs.nixlore.dev> <228473.rc1179651591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228473#discussion_r1179700891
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

Ah thanks, I get it now.  I need to refactor these conditionals, it's gotten to the point where even I don't remember why some of them are there, which is really bad.
