From: "RPGHank" <RPGHank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Session Crashes with Auto-Login
Date: Fri, 22 Jan 2021 06:01:21 +0000
Message-ID: <103746.c765151331@nixpkgs.nixlore.dev>
In-Reply-To: <103746@nixpkgs.nixlore.dev>
References: <103746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103746#issuecomment-765151331
X-GitHub-Login: RPGHank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same bug but sometimes GNOME automatically restarts after crashing, but into an X11 session despite having set Wayland as the default
I discovered that GNOME shell doesn't crash when it takes a long time to boot and logs in normally into a normal Wayland session (which might make the bug harder to reproduce)
Maybe `services.xserver.displayManager.gdm.autoLogin.delay` might help then?
I'm on unstable as well btw
