From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GDM failing to start on boot: white screen, "Please contact a system administrator"
Date: Thu, 16 Dec 2021 14:49:23 +0000
Message-ID: <149539.c995887156@nixpkgs.nixlore.dev>
In-Reply-To: <149539@nixpkgs.nixlore.dev>
References: <149539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149539#issuecomment-995887156
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've opened an issue upstream with all the information I have: https://gitlab.gnome.org/GNOME/gdm/-/issues/756

It turns out the crash doesn't happen if autologin is enabled without a delay, which is why the tests didn't catch it. Adding `gdm.autoLogin.delay = 1;` to the `gnome` test seems to make it hang when it should fail (and succeed when it should succeed), I'll see if I can fix that.
