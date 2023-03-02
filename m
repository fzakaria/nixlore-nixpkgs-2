From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Replace lisp-modules with implementation based on github:uthar/nix-cl
Date: Thu, 02 Mar 2023 16:06:19 +0000
Message-ID: <216051.rc1123344896@nixpkgs.nixlore.dev>
In-Reply-To: <216051.rc1111250979@nixpkgs.nixlore.dev>
References: <216051@nixpkgs.nixlore.dev> <216051.rc1111250979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216051#discussion_r1123344896
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules/default.nix b/pkgs/development/lisp-modules/default.nix
> @@ -0,0 +1,299 @@
> [...]
> +      dontStrip = true;
> +
> +    } // (args // {
> +      src = if builtins.length (args.patches or []) > 0
> +            then pkgs.applyPatches { inherit (args) src patches; }
> +            else args.src;
> +      patches = [];
> +      propagatedBuildInputs = args.propagatedBuildInputs or []

Yes, patches are empty by default, but it also appears in args which is merged into the final attrset. We want to applyPatches manually and set it to an empty list afterwards

for `propagatedBuildInputs`, It was part of this: https://github.com/NixOS/nixpkgs/pull/202726 @mmarx do you remember why it was needed?
