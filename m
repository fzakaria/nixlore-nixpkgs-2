From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome language & locale settings are not applied
Date: Wed, 07 Dec 2022 14:17:54 +0000
Message-ID: <166913.c1341034210@nixpkgs.nixlore.dev>
In-Reply-To: <166913@nixpkgs.nixlore.dev>
References: <166913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166913#issuecomment-1341034210
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switching the login shell to xonsh can work around this issue. There's probably some problem with xonsh, which causes https://github.com/NixOS/nixpkgs/issues/188404, but it happens to behave as expected in this situation.

Update 2022-12-12: Maybe this is because xonsh only loads xonshrc in interactive mode. See https://github.com/xonsh/xonsh/issues/4377

Update 2024-4-21: Now the xonsh bug is fixed, and I have to set `LANG` in my `~/.xonshrc`. Maybe setting this environment variable at user level where it can be loaded by your session is a universal workaround.
