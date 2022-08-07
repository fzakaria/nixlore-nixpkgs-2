From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gobject-introspection: fix non-meson cross builds
Date: Sun, 07 Aug 2022 20:26:24 +0000
Message-ID: <185097.rc939718389@nixpkgs.nixlore.dev>
In-Reply-To: <185097.patch.267ef1f2dee1@nixpkgs.nixlore.dev>
References: <185097@nixpkgs.nixlore.dev> <185097.patch.267ef1f2dee1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185097#discussion_r939718389
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gobject-introspection/wrappers/g-ir-scanner-qemuwrapper.sh b/pkgs/development/libraries/gobject-introspection/wrappers/g-ir-scanner-qemuwrapper.sh
> @@ -0,0 +1,27 @@
> [...]
> +        if [[ -f "$d/Makefile" && "$d" != *"subproject"* ]]; then
> +            GIR_EXTRA_LIBS_PATH="$(readlink -f "$d/.libs"):$GIR_EXTRA_LIBS_PATH"
> +            export GIR_EXTRA_LIBS_PATH
> +        fi
> +    done < <(find "$NIX_BUILD_TOP" -type d)
> +}
> +
> +findfunc

When this is only used once I don't think we need to wrap it in a function.
