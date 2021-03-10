From: "timstott" <timstott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins: rename function to build plugin
Date: Wed, 10 Mar 2021 07:54:37 +0000
Message-ID: <115718.rc591173511@nixpkgs.nixlore.dev>
In-Reply-To: <115718.patch.daea4b1134f4@nixpkgs.nixlore.dev>
References: <115718@nixpkgs.nixlore.dev> <115718.patch.daea4b1134f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115718#discussion_r591173511
X-GitHub-Login: timstott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -1,7 +1,6 @@
>  { lib
>  , fetchFromGitHub
>  , pkgs
> -, reattach-to-user-namespace

:nail_care: I have collocated inside the plugin derivation.
```diff
- sed -e 's:reattach-to-user-namespace:${reattach-to-user-namespace}/bin/reattach-to-user-namespace:g' -i $target/sensible.tmux
+ sed -e 's:reattach-to-user-namespace:${pkgs.reattach-to-user-namespace}/bin/reattach-to-user-namespace:g' -i $target/sensible.tmux
```
