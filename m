From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GTK_THEME is not set by plasma wayland
Date: Thu, 30 Jun 2022 15:04:25 +0000
Message-ID: <155292.c1171335047@nixpkgs.nixlore.dev>
In-Reply-To: <155292@nixpkgs.nixlore.dev>
References: <155292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155292#issuecomment-1171335047
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Another troubleshoot point would be deleting files in .configh/gtk

Tried it. No luck.

>Firefox is under wayland without problems.I do not know how to check for other apps

An easy way to check it is by using `xeyes`: if you focus on the window and the eyes still follow the cursor, then that window is using XWayland. If the eyes are not following the window after you focus on it, then it's in pure Wayland.
I don't know if you know it, but Firefox does not use Wayland by default, it requires an environment variable: `MOZ_ENABLE_WAYLAND=1` (already enabled if using the package `firefox-wayland`).
(By the way, GTK apps with the Breeze theme are supposed to have the maximize and minimize buttons on the window decoration. Also note that Firefox lets the DE draw the window decoration if "Title Bar" is enabled, so make sure to test with "Title Bar" disabled (it's in "Customize Toolbar") if you want to test.)

If after all these tests to see if this is a problem only on my end result in the problem being only on my end... any other suggestions?
