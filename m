From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.vim-tmux-focus-events: init at unstable 2010-10-06
Date: Tue, 03 Nov 2020 23:03:06 +0000
Message-ID: <102661.rc517006430@nixpkgs.nixlore.dev>
In-Reply-To: <102661.patch.d585d999b5db@nixpkgs.nixlore.dev>
References: <102661@nixpkgs.nixlore.dev> <102661.patch.d585d999b5db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102661#discussion_r517006430
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -392,6 +392,24 @@ in rec {
> [...]
> +    meta = {
> +      homepage = "https://github.com/tmux-plugins/vim-tmux-focus-events";
> +      description = "Makes FocusGained and FocusLost autocommand events work in vim when using tmux";
> +      license = stdenv.lib.licenses.mit;
> +      platforms = stdenv.lib.platforms.unix;
> +      maintainers = with stdenv.lib.maintainers; [ ronanmacf ];
> +    };
> +  };

```suggestion
  vim-tmux-focus-events = mkDerivation {
    pluginName = "vim-tmux-focus-events";
    version = "unstable-2020-10-05";

    src = fetchFromGitHub {
      owner = "tmux-plugins";
      repo = "vim-tmux-focus-events";
      rev = "a568192ca0de4ca0bd7b3cd0249aad491625c941";
      sha256 = "130l73v18md95djkc4s9d0fr018f8f183sjcgy7dgldwdaxlqdi1";
    };

    meta = with stdenv.lib; {
      homepage = "https://github.com/tmux-plugins/vim-tmux-focus-events";
      description = "Makes FocusGained and FocusLost autocommand events work in vim when using tmux";
      license = licenses.mit;
      platforms = platforms.unix;
      maintainers = with maintainers; [ ronanmacf ];
    };
  };
```
