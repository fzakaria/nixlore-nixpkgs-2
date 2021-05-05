From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-flashback: add option to remove gnome-panel, auto-generate wmName
Date: Wed, 05 May 2021 08:08:33 +0000
Message-ID: <113957.c832498419@nixpkgs.nixlore.dev>
In-Reply-To: <113957@nixpkgs.nixlore.dev>
References: <113957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113957#issuecomment-832498419
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I see.

The systemd units containing `@` sign in the name are instantiated templates, the name before `@` being the name of the original unit.

I suspect that before, the whole `gnome-session@gnome-flashback-metacity.target` instance created by systemd was being replaced by the one from the package, which can lead to the flashback instance being outdated.

Likely, to prevent that, upstream decided to switch to drop-in overrides, which use the original instance auto-created by systemd from `gnome-session@.target` and only override few specific fields listed in the `.conf` file.

So I would just copy what is now in the package, just like we did before. Do not forget to adjust to the new unit name.
