From: "alex-demetriou" <alex-demetriou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: init aarch64 darwin
Date: Fri, 04 Mar 2022 22:36:20 +0000
Message-ID: <125051.rc819962568@nixpkgs.nixlore.dev>
In-Reply-To: <125051.rc815383229@nixpkgs.nixlore.dev>
References: <125051@nixpkgs.nixlore.dev> <125051.rc815383229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125051#discussion_r819962568
X-GitHub-Login: alex-demetriou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/slack/default.nix b/pkgs/applications/networking/instant-messengers/slack/default.nix
> @@ -195,7 +194,10 @@ let
>        runHook preInstall
>        mkdir -p $out/Applications/Slack.app
>        cp -R . $out/Applications/Slack.app
> -      /usr/bin/defaults write com.tinyspeck.slackmacgap SlackNoAutoUpdates -bool YES
> +    '' + lib.optionalString (!stdenv.isAarch64) ''
> +      # on aarch64-darwin we get: Could not write domain com.tinyspeck.slackmacgap; exiting
> +      /usr/bin/defaults write com.tinyspeck.slackmacgap SlackNoAutoUpdates -Bool YES

> `-Bool` is wrong. `-bool` was correct.

Yup, I can run the command myself successfully when I use the correct casing `-bool`.
From the `installPhase`, though, it's still not happy.
> When Intel Mac users are trying install Slack, it fails.

Looks like the original issue was not limited to `aarch64-darwin` after all. Maybe something changed at the OS level, or whoever tested on Intel had something different in their nix setup. I'm having the same issue on `x86_64-darwin`.
