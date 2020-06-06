From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.better-mouse-mode: init at unstable-2017-10-16
Date: Sat, 06 Jun 2020 00:50:19 +0000
Message-ID: <89477.rc436220846@nixpkgs.nixlore.dev>
In-Reply-To: <89477.patch.7925e21002dd@nixpkgs.nixlore.dev>
References: <89477@nixpkgs.nixlore.dev> <89477.patch.7925e21002dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89477#discussion_r436220846
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -64,6 +64,17 @@ in rec {
> [...]
> +    version = "unstable-2017-10-16";
> +    src = fetchFromGitHub {
> +      owner = "NHDaly";
> +      repo = "tmux-better-mouse-mode";
> +      rev = "aa59077c635ab21b251bd8cb4dc24c415e64a58e";
> +      hash = "sha256:nPNa3JvDgptGvy2vpo0WSZytyu7kFSEn/Jp/OGA0ZBg=";
> +    };
> +  };

It appears that this plugin is unmaintained and may not work with tmux 3.0 (which we now have):

https://github.com/NHDaly/tmux-better-mouse-mode/issues/41

> huh, good to know. Maybe this package can just be parked if it's not really needed on 3.0 anymore? That would be great! This only existed as a stopgap while waiting for better mouse support in tmux itself anyway

If you need this, it might be more suited for the NUR: https://github.com/nix-community/NUR
