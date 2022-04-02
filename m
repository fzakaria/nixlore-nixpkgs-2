From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcr: use wrapGAppsHook
Date: Sat, 02 Apr 2022 11:44:17 +0000
Message-ID: <166920.c1086622140@nixpkgs.nixlore.dev>
In-Reply-To: <166920@nixpkgs.nixlore.dev>
References: <166920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166920#issuecomment-1086622140
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks good. But just out of curiosity, does it cause any issues?

Yes, the `gcr-prompter` is started from dbus and it didn't work without this change.  I believe gnome sets `XDG_DATA_DIRS` on startup and then runs `dbus-update-activation-environment --all`, which masks this issue if you're using gnome.
