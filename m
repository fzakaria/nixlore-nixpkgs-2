From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] makeSetupHook: support depsTargetTargetPropagated (fix using hooks when strictDeps)
Date: Sun, 01 Jan 2023 06:40:14 +0000
Message-ID: <208537.rc1059712050@nixpkgs.nixlore.dev>
In-Reply-To: <208537.patch.8be7ab60b17f@nixpkgs.nixlore.dev>
References: <208537@nixpkgs.nixlore.dev> <208537.patch.8be7ab60b17f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208537#discussion_r1059712050
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/wrap-gapps-hook/default.nix b/pkgs/build-support/setup-hooks/wrap-gapps-hook/default.nix
> @@ -27,16 +28,22 @@ makeSetupHook {
> [...]
> +  # depsTargetTargetPropagated will be buildInputs
> +  # the librsvg above should be removed but kept to not break anything that implicitly depended on its binaries
> +  depsTargetTargetPropagated = assert (lib.assertMsg (!targetPackages ? raw) "wrapGAppsHook must be in nativeBuildInputs"); lib.optionals isGraphical [
> +    # librsvg provides a module for gdk-pixbuf to allow rendering
> +    # SVG icons. Most icon themes are SVG-based and so are some
> +    # graphics in GTK (e.g. cross for closing window in window title bar)
> +    # so it is pretty much required for applications using GTK.
> +    librsvg

This should probably go to a separate commit from “makeSetupHook: support depsTargetTargetPropagated”
