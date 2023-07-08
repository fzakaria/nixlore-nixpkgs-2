From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sddm: enable Wayland support
Date: Sat, 08 Jul 2023 13:37:13 +0000
Message-ID: <242009.c1627287910@nixpkgs.nixlore.dev>
In-Reply-To: <242009@nixpkgs.nixlore.dev>
References: <242009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242009#issuecomment-1627287910
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, with extra changes mentioned in the previous PR (getting rid of QT_PLUGIN_PATH from environment.profileRelativeSessionVariables)

I managed to get it working now without this, by adding `layer-shell-qt` and `kirigami2` to SDDMs build inputs, like oxalica suggested. Some things I noticed:
Good: Less glitches (e.g. the screen does not briefly turn completely black when the greeter starts and exits).
Neutral: Keyboard layout stuff works out of the box the same way as with my show Weston configuration (i.e. correct layout is applied, but US English is displayed).
Neutral: The greeter window appearing is animated. Some people may like it, some may not like it, but it's minor either way.
Bad: Tap-to-click does not work in the greeter. (I have not tried left-handed mode.)
