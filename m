From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Notifications and other popups are treated like "normal" windows on Plasma Wayland
Date: Wed, 02 Jun 2021 17:51:49 +0000
Message-ID: <118650.c853258436@nixpkgs.nixlore.dev>
In-Reply-To: <118650@nixpkgs.nixlore.dev>
References: <118650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118650#issuecomment-853258436
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg I don't have much confidence in my findings.

Reading through kwin's and plasma-* and kwayland* projects a bit hapazardly I found out that *maybe it's totally expected that window roles are normal under wayland*. Though I'm not confident either in those findings.

**EDIT**: yeah, forcing the *Notification* role through `shellSurface->setRole(KWayland::Client::PlasmaShellSurface::Role::Notification)` for `Dialog::Notification` "type" dialogs in `src/plasmaquick/dialog.cpp` crashes Plasma Mobile :/. Whatever this means makes me think the window having the "Normal" window type is a red herring.
