From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gobject-introspection: propagate self/targetself to avoid having to add gobject-introspection to buildInputs
Date: Thu, 08 Sep 2022 21:15:22 +0000
Message-ID: <189215.rc966428721@nixpkgs.nixlore.dev>
In-Reply-To: <189215.patch.8f40fcbb4cab@nixpkgs.nixlore.dev>
References: <189215@nixpkgs.nixlore.dev> <189215.patch.8f40fcbb4cab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189215#discussion_r966428721
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gobject-introspection/wrapper.nix b/pkgs/development/libraries/gobject-introspection/wrapper.nix
> @@ -18,6 +18,7 @@ in
>  
>  (gobject-introspection-unwrapped.override args).overrideAttrs (previousAttrs: {
>    pname = "gobject-introspection-wrapped";
> +  depsTargetTargetPropagated = [ gobject-introspection-unwrapped ];

I am still not convinced this is correct solution for the Meson issue. `gobject-introspection` in `buildInputs` only makes sense for apps (since they will need cairo’s or GLib’s typelibs). Libraries (for which the Meson’s GIR generation is relevant) should not need those.
