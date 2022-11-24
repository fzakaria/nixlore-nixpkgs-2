From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthingtray: error loading plasmoid's QML
Date: Thu, 24 Nov 2022 10:42:07 +0000
Message-ID: <199596.c1326269976@nixpkgs.nixlore.dev>
In-Reply-To: <199596@nixpkgs.nixlore.dev>
References: <199596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199596#issuecomment-1326269976
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm really sorry it took me forever to actually test it - had issues with the system I use it on.
> 
> Anyway, the desktop file wasn't my issue either - I didn't realize the thing in tray is not the autostarted desktop file / syncthingtray process, but the **plasmoid** which is apparently a completely different beast running within the plasmashell process rather then a separate one. It appears automatically in tray unless I use syncthingtray with `.override { plasmoidSupport = false; }` and can not be removed from there through plasma controls. Launching the `syncthingtray` process actually creates a second icon, which behaves properly.

I'm not sure I followed.. Does it work if you set `syncthingtray.override { plasmoidSupport = true; }`? [PR #200524](https://nixpk.gs/pr-tracker.html?pr=200524) has landed in `nixos-unstable` so the environment issue fixed there should affect you somehow I think. Feel free to reopen the issue.
