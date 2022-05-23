From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] airgeddon: init at 11.01
Date: Mon, 23 May 2022 20:34:04 +0000
Message-ID: <173885.rc879844559@nixpkgs.nixlore.dev>
In-Reply-To: <173885.rc879574130@nixpkgs.nixlore.dev>
References: <173885@nixpkgs.nixlore.dev> <173885.rc879574130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173885#discussion_r879844559
X-GitHub-Login: thiagokokada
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

CC @abathur. You may want to take a look at this.
