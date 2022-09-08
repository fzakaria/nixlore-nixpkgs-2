From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gobject-introspection: propagate self/targetself to avoid having to add gobject-introspection to buildInputs
Date: Thu, 08 Sep 2022 21:27:43 +0000
Message-ID: <189215.rc966436225@nixpkgs.nixlore.dev>
In-Reply-To: <189215.rc966428721@nixpkgs.nixlore.dev>
References: <189215@nixpkgs.nixlore.dev> <189215.rc966428721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189215#discussion_r966436225
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gobject-introspection/wrapper.nix b/pkgs/development/libraries/gobject-introspection/wrapper.nix
> @@ -18,6 +18,7 @@ in
>  
>  (gobject-introspection-unwrapped.override args).overrideAttrs (previousAttrs: {
>    pname = "gobject-introspection-wrapped";
> +  depsTargetTargetPropagated = [ gobject-introspection-unwrapped ];

It would be nice to remove it but (meson,configure script,probably cmake too) build systems look for it with pkg-config and use the binary variables in the pc file
