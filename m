From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] phosh: init at 0.10.2
Date: Fri, 30 Apr 2021 02:50:50 +0000
Message-ID: <121226.rc623550236@nixpkgs.nixlore.dev>
In-Reply-To: <121226.rc623548022@nixpkgs.nixlore.dev>
References: <121226@nixpkgs.nixlore.dev> <121226.rc623548022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121226#discussion_r623550236
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/phoc/default.nix b/pkgs/applications/misc/phoc/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +let
> +  # See upstream report and fix in Alpine
> +  # - https://source.puri.sm/Librem5/phosh/-/issues/422
> +  # - https://gitlab.alpinelinux.org/alpine/aports/-/merge_requests/14522
> +  phocWlroots = wlroots.overrideAttrs (old: {
> +    patches = (old.patches or []) ++ [
> +      ./0001-Revert-layer-shell-error-on-0-dimension-without-anch.patch
> +      ./0002-stop-including-eglmesaext-h.patch

The first one is from the MR linked in the comment, and the second one is https://github.com/swaywm/wlroots/commit/e18599b05e0f0cbeba11adbd489e801285470eab to resolve the missing `EGL/eglmesaext.h` build error (`WLR_HAS_EGLMESAEXT_H` is somehow set in the build process).
