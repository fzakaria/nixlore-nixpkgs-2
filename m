From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtk-doc + json-glib: fix cross-compilation
Date: Tue, 06 Apr 2021 00:43:51 +0000
Message-ID: <117914.rc607414072@nixpkgs.nixlore.dev>
In-Reply-To: <117914.patch.8e14bce57181@nixpkgs.nixlore.dev>
References: <117914@nixpkgs.nixlore.dev> <117914.patch.8e14bce57181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117914#discussion_r607414072
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/json-glib/default.nix b/pkgs/development/libraries/json-glib/default.nix
> @@ -14,25 +14,35 @@
> [...]
>    };
>  
> +  strictDeps = true;
> +
> +  depsBuildBuild = [
> +    pkg-config
> +  ] ++ lib.optionals (!isCross) [
> +    gobject-introspection

GIR files produced by `gobject-introspection` are platform specific (they basically describe the ABI of the library) so IIUC `gobject-introspection` should target host platform and therefore should go to `depsBuildHost` (i.e. `nativeBuildInputs`).
