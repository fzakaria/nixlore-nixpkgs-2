From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: appimage-run: Could not load the Qt platform plugin "xcb" in "" even though it was found.
Date: Tue, 20 Jun 2023 20:30:44 +0000
Message-ID: <238820.c1599454411@nixpkgs.nixlore.dev>
In-Reply-To: <238820@nixpkgs.nixlore.dev>
References: <238820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238820#issuecomment-1599454411
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's happening here is that the AppImage bundles an old version of Qt, and we set QT_PLUGIN_PATH to our new Qt version (and a bunch of other things), and the old Qt version tries to load the new Qt plugins and explodes. Ideally, the appimage would just not leak that into the environment, but alas.
