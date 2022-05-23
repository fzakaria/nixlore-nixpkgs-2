From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] airgeddon: init at 11.01
Date: Mon, 23 May 2022 20:32:33 +0000
Message-ID: <173885.rc879843589@nixpkgs.nixlore.dev>
In-Reply-To: <173885.rc879574130@nixpkgs.nixlore.dev>
References: <173885@nixpkgs.nixlore.dev> <173885.rc879574130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173885#discussion_r879843589
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/airgeddon/default.nix b/pkgs/tools/networking/airgeddon/default.nix
> @@ -0,0 +1,126 @@
> [...]
> +      ' .airgeddonrc
> +
> +    sed -Ei '
> +      s|\$\(pwd\)|${placeholder "out"}/share/airgeddon;scriptfolder=${placeholder "out"}/share/airgeddon/|
> +      s|\$\{0\}|${placeholder "out"}/bin/airgeddon|
> +      s|tmux send-keys -t "([^"]+)" "|tmux send-keys -t "\1" "export PATH=\\"$PATH\\"; |
> +      ' airgeddon.sh
> +  '';

I did try, and it helped me find many non-listed dependencies. But this is beyond a simple packager's job. This script generates other scripts in `/tmp` during runtime and launches them in nested tmux/xterm sessions.

Attaching the effort it took for it to launch, in the hope it may help find more dependencies in later updates: https://gist.github.com/PedroHLC/e6cefa4dce6474d27f3a91f4ff929a67
