From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] airgeddon: init at 11.01
Date: Mon, 23 May 2022 20:53:53 +0000
Message-ID: <173885.rc879857885@nixpkgs.nixlore.dev>
In-Reply-To: <173885.rc879574130@nixpkgs.nixlore.dev>
References: <173885@nixpkgs.nixlore.dev> <173885.rc879574130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173885#discussion_r879857885
X-GitHub-Login: abathur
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

Hehe. I keep a search open, so I'd noticed your comment this morning. I noticed how large airgeddon was and was going to be a bit surprised if there wasn't a blocker in there somewhere.

I assume it'll just make a good addition to the list of ~white-whales, but I'll try to find time to poke at it tonight in case there's something that I know a way past.

@PedroHLC thanks for posting the gist :)
