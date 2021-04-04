From: "kidd" <kidd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins.extrakto: init at unstable-2021-02-17
Date: Sun, 04 Apr 2021 21:27:03 +0000
Message-ID: <113726.rc606855875@nixpkgs.nixlore.dev>
In-Reply-To: <113726.rc591146399@nixpkgs.nixlore.dev>
References: <113726@nixpkgs.nixlore.dev> <113726.rc591146399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113726#discussion_r606855875
X-GitHub-Login: kidd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -145,6 +145,24 @@ in rec {
> [...]
> +    version = "unstable-2021-02-17";
> +    src = fetchFromGitHub {
> +      owner = "laktak";
> +      repo = "extrakto";
> +      rev = "45201c7331f9c2964f278df11cf5aba8dc466155";
> +      sha256 = "0as8f4l9cqlq0haw95sagv7n83r3m817prjpn4yc5bh8x75adl25";
> +    };
> +    dependencies = [ pkgs.fzf pkgs.python3 pkgs.xclip ];

Ok, I tried to follow the guides of that comment and I think I got it working now, could you do a quick review on that?

following the steps and ending with `tmux -f tmux.conf` worked, so I guess it's ok now, but I might be missing something and it may be picking the global one (it shouldn't, due to the nix-shell --pure, right?)
