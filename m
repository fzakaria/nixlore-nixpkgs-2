From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtk-doc + json-glib: fix cross-compilation
Date: Wed, 07 Apr 2021 18:48:56 +0000
Message-ID: <117914.rc608915285@nixpkgs.nixlore.dev>
In-Reply-To: <117914.rc607414761@nixpkgs.nixlore.dev>
References: <117914@nixpkgs.nixlore.dev> <117914.rc607414761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117914#discussion_r608915285
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/json-glib/default.nix b/pkgs/development/libraries/json-glib/default.nix
> @@ -14,25 +14,35 @@
> [...]
>  
> +  strictDeps = true;
> +
> +  depsBuildBuild = [
> +    pkg-config
> +  ] ++ lib.optionals (!isCross) [
> +    gobject-introspection
> +    gtk-doc

I've changed the PR up so json-glib dependencies are just in nativeBuildInputs. This required disabling strictDeps again.
