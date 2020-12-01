From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins.dracula: init at unstable-2020-12-2
Date: Tue, 01 Dec 2020 18:19:46 +0000
Message-ID: <104652.rc533625050@nixpkgs.nixlore.dev>
In-Reply-To: <104652.patch.4a636081ec9a@nixpkgs.nixlore.dev>
References: <104652@nixpkgs.nixlore.dev> <104652.patch.4a636081ec9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104652#discussion_r533625050
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -127,6 +127,24 @@ in rec {
> [...]
> +    meta = {
> +      homepage = "https://draculatheme.com/tmux";
> +      description = "A feature packaed Dracula theme for tmux!";
> +      license = stdenv.lib.licenses.mit;
> +      platforms = stdenv.lib.platforms.unix;
> +      maintainers = with stdenv.lib.maintainers; [ ethancedwards8 ];
> +    };
> +  };

```suggestion
    meta = with stdenv.lib; {
      homepage = "https://draculatheme.com/tmux";
      description = "A feature packaed Dracula theme for tmux!";
      license = licenses.mit;
      platforms = platforms.unix;
      maintainers = with maintainers; [ ethancedwards8 ];
    };
  };
```

But won't block the merge.
