From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] phosh: init at 0.10.2
Date: Fri, 30 Apr 2021 03:26:39 +0000
Message-ID: <121226.rc623564076@nixpkgs.nixlore.dev>
In-Reply-To: <121226.rc623548022@nixpkgs.nixlore.dev>
References: <121226@nixpkgs.nixlore.dev> <121226.rc623548022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121226#discussion_r623564076
X-GitHub-Login: jtojnar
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

Then we should include that in a comment on the line before the patch. Also maybe we could just use `fetchpatch`.
