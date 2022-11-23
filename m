From: "evilmav" <evilmav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthingtray: error loading plasmoid's QML
Date: Wed, 23 Nov 2022 23:42:57 +0000
Message-ID: <199596.c1325774824@nixpkgs.nixlore.dev>
In-Reply-To: <199596@nixpkgs.nixlore.dev>
References: <199596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199596#issuecomment-1325774824
X-GitHub-Login: evilmav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm really sorry it took me forever to actually test it - had issues with the system I use it on.

Anyway, the desktop file wasn't my issue either - I didn't realize the thing in tray is not the autostarted desktop file / syncthingtray process, but the **plasmoid** which is apparently a completely different beast running within the plasmashell process rather then a separate one. It appears automatically in tray unless I use syncthingtray with `.override { plasmoidSupport = false; }` and can not be removed from there through plasma controls. Launching the `syncthingtray` process actually creates a second icon, which behaves properly.
