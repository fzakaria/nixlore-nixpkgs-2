From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xu4: init at 1.4.3
Date: Mon, 06 Apr 2026 11:28:00 +0000
Message-ID: <181866.rc3039203351@nixpkgs.nixlore.dev>
In-Reply-To: <181866.patch.9acdf312fe08@nixpkgs.nixlore.dev>
References: <181866@nixpkgs.nixlore.dev> <181866.patch.9acdf312fe08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181866#discussion_r3039203351
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xu/xu4/package.nix b/pkgs/by-name/xu/xu4/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +  preConfigure = ''
> +    patchShebangs configure
> +  '';
> +
> +  postConfigure = ''
> +    # need to report this upstream
> +    sed --in-place 's/-Wall/-Wno-error=format-security/g' src/Makefile

This `sed` replaces `-Wall` entirely, which unintentionally drops all `-Wall` warnings instead of only addressing the `format-security` issue. Suggestion (mandatory): adjust the patch to preserve `-Wall` (e.g., append `-Wno-error=format-security`), or handle it via `NIX_CFLAGS_COMPILE`/removing the specific `-Werror=format-security` flag if that’s what the build system sets.
```suggestion
    sed --in-place 's/-Wall/-Wall -Wno-error=format-security/g' src/Makefile
```
