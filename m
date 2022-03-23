From: "tylerlevine" <tylerlevine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: init aarch64 darwin
Date: Wed, 23 Mar 2022 00:42:10 +0000
Message-ID: <125051.rc832741999@nixpkgs.nixlore.dev>
In-Reply-To: <125051.rc815383229@nixpkgs.nixlore.dev>
References: <125051@nixpkgs.nixlore.dev> <125051.rc815383229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125051#discussion_r832741999
X-GitHub-Login: tylerlevine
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

Same thing here, running `/usr/bin/defaults write com.tinyspeck.slackmacgap SlackNoAutoUpdates -bool YES` works in a terminal, but fails with `defaults[2342:1734766] Could not write domain com.tinyspeck.slackmacgap; exiting` when run from the `installPhase`.
