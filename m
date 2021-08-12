From: "bastimeyer" <bastimeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamlink-twitch-gui-bin: fix missing player error
Date: Thu, 12 Aug 2021 17:11:39 +0000
Message-ID: <133568.c897814726@nixpkgs.nixlore.dev>
In-Reply-To: <133568@nixpkgs.nixlore.dev>
References: <133568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133568#issuecomment-897814726
X-GitHub-Login: bastimeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Error: error: The default player (VLC) does not seem to be installed

This a Streamlink error, not a Streamlink Twitch GUI one:
https://github.com/streamlink/streamlink/blob/2.3.0/src/streamlink_cli/main.py#L96-L99

Streamlink Twitch GUI does not set Streamlink's `--player` parameter by default and lets Streamlink choose one on its own. The resulting player can depend on the user's Streamlink config file(s) in this case.
https://streamlink.github.io/cli.html#configuration-file

> if someone could submit a pr upstream to add `/run/current-system/sw/bin`

Streamlink Twitch GUI's `players.json` is only relevant when the user has optionally selected a player profile in the settings menu. This will set the `--player` and `--player-args` Streamlink parameters with values from its own player path resolver. This is either the resolved player path from custom user input, or the resolved player path from the `PATH` env var, or one of the default values from the `players.json` data. Adding NixOS-specific player fallback paths to the Twitch GUI's `players.json` does not ensure that the player will be found, unless the user has selected this player profile.

I don't have any experience with NixOS, but you should not add VLC as a dependency here. It does only make sense for the Streamlink package, because it defaults to `vlc` in the `PATH` env var, not Streamlink Twitch GUI.
https://github.com/streamlink/streamlink/blob/2.3.0/src/streamlink_cli/utils/player.py#L33
