From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xu4: init at 1.4.3
Date: Mon, 06 Apr 2026 13:44:21 +0000
Message-ID: <181866.rc3039735736@nixpkgs.nixlore.dev>
In-Reply-To: <181866.rc1378131308@nixpkgs.nixlore.dev>
References: <181866@nixpkgs.nixlore.dev> <181866.rc1378131308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181866#discussion_r3039735736
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xu4/default.nix b/pkgs/games/xu4/default.nix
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

The -Werror=format-security flag does not appear to be set in the upstream Makefile at this version, so there is nothing to disable. The sed in postConfigure was already working around an unrelated -Wall issue.
