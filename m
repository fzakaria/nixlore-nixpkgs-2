From: "spinylobster" <spinylobster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: init aarch64 darwin
Date: Sun, 27 Feb 2022 03:37:28 +0000
Message-ID: <125051.rc815383229@nixpkgs.nixlore.dev>
In-Reply-To: <125051.patch.5facd430d4ae@nixpkgs.nixlore.dev>
References: <125051@nixpkgs.nixlore.dev> <125051.patch.5facd430d4ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125051#discussion_r815383229
X-GitHub-Login: spinylobster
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

https://github.com/hlolli/nixpkgs/blob/5facd430d4aedae75f8c4027fa62624225b9e752/pkgs/applications/networking/instant-messengers/slack/default.nix#L199
`-Bool` is wrong. `-bool` was correct.
When Intel Mac users are trying install Slack, it fails.
