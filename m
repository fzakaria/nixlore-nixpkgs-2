From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-upstream: workaround build failure due to missing libgcc
Date: Tue, 22 Aug 2023 10:13:49 +0000
Message-ID: <250710.rc1301420410@nixpkgs.nixlore.dev>
In-Reply-To: <250710.patch.0383f5f2d2aa@nixpkgs.nixlore.dev>
References: <250710@nixpkgs.nixlore.dev> <250710.patch.0383f5f2d2aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250710#discussion_r1301420410
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/radicle-upstream/default.nix b/pkgs/applications/version-management/radicle-upstream/default.nix
> @@ -25,7 +25,7 @@ let
>      src = contents;
>  
>      nativeBuildInputs = [ autoPatchelfHook ];
> -    buildInputs = [ zlib ];
> +    buildInputs = [ zlib stdenv.cc.cc.libgcc or null ];

Please add parens for clarity. I'm surprised that even evals.

I think something along the lines of `++ optionals stdenv.cc.isGNU [ stdenv.cc.cc.libgcc ]` would be cleaner and easier to read.  
A comment explaining why it needs this would also be nice.

Also why is it cc.cc? Not very knowledgable about stdenv.
