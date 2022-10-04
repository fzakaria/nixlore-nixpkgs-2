From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce mkBinaryCache function
Date: Tue, 04 Oct 2022 11:14:43 +0000
Message-ID: <194345.rc986736824@nixpkgs.nixlore.dev>
In-Reply-To: <194345.r1129729099@nixpkgs.nixlore.dev>
References: <194345@nixpkgs.nixlore.dev> <194345.r1129729099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194345#discussion_r986736824
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/binary-cache.nix b/pkgs/build-support/binary-cache.nix
> @@ -0,0 +1,77 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation {
> +  inherit name;
> +
> +  __structuredAttrs = true;
> +
> +  exportReferencesGraph.closure = rootPaths;

~~Isn't `exportReferencesGraph` [supposed to be a list](https://nixos.org/manual/nix/unstable/language/advanced-attributes.html#adv-attr-exportReferencesGraph) rather than an attrset `{closure = ...}`?~~

I guess not, since `build-support/closure-info.nix` does this too...
