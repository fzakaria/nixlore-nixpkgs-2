From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: init aarch64 darwin
Date: Mon, 31 May 2021 09:26:28 +0000
Message-ID: <125051.rc642349977@nixpkgs.nixlore.dev>
In-Reply-To: <125051.rc642348819@nixpkgs.nixlore.dev>
References: <125051@nixpkgs.nixlore.dev> <125051.rc642348819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125051#discussion_r642349977
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/slack/default.nix b/pkgs/applications/networking/instant-messengers/slack/default.nix
> @@ -174,7 +182,8 @@ let
>      installPhase = ''
>        mkdir -p $out/Applications/Slack.app
>        cp -R . $out/Applications/Slack.app
> -      /usr/bin/defaults write com.tinyspeck.slackmacgap SlackNoAutoUpdates -bool YES
> +    '' + lib.optionalString (!stdenv.isAarch64) ''

Please put the explanation in the comment why this is needed
