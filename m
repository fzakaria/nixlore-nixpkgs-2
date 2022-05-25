From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] airgeddon: init at 11.01
Date: Wed, 25 May 2022 05:44:31 +0000
Message-ID: <173885.rc881238413@nixpkgs.nixlore.dev>
In-Reply-To: <173885.rc879574130@nixpkgs.nixlore.dev>
References: <173885@nixpkgs.nixlore.dev> <173885.rc879574130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173885#discussion_r881238413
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

I gave this a try myself tonight and have 3 thoughts:
1. Thanks for giving resholve a really thorough try, @PedroHLC. This is one of the most ambitious packages a first-time resholve user has attempted, so I'm curious how well the documentation worked. (Feel free to ignore this--I don't really expect more of your time. But, I'd also be happy to chat about it over Matrix, or via the email in my profile?)
2. I think abathur/resholve#78 may make a few bits of this a little cleaner, so I'm inclined to hold up for that before giving it another try. I'll bump it up my priority list.
3. > @PedroHLC: This script generates other scripts in /tmp during runtime and launches them in nested tmux/xterm sessions.

    I'm curious if resholve was causing a specific problem here, and if so--what it looked like?
