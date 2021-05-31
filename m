From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: init aarch64 darwin
Date: Mon, 31 May 2021 09:25:56 +0000
Message-ID: <125051.rc642349665@nixpkgs.nixlore.dev>
In-Reply-To: <125051.rc642348819@nixpkgs.nixlore.dev>
References: <125051@nixpkgs.nixlore.dev> <125051.rc642348819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125051#discussion_r642349665
X-GitHub-Login: hlolli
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

as I wrote in "things done"

I had to remove the "defaults write com.tinyspeck.slackmacgap" part from aarch64, otherwise 2021-05-31 08:58:32.751 defaults[36345:252092] Could not write domain com.tinyspeck.slackmacgap; exiting

So I was getting these errors "Could not write domain".
