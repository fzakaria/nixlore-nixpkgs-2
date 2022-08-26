From: "eddyb" <eddyb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gtk settings not respected in plasma wayland session
Date: Fri, 26 Aug 2022 10:57:21 +0000
Message-ID: <152914.c1228353183@nixpkgs.nixlore.dev>
In-Reply-To: <152914@nixpkgs.nixlore.dev>
References: <152914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152914#issuecomment-1228353183
X-GitHub-Login: eddyb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I now suspect a strange `dconf` interaction: https://github.com/NixOS/nixpkgs/issues/180720#issuecomment-1228334905

I've also left a comment at https://bugs.kde.org/show_bug.cgi?id=447755#c6 with these suggestions:
- make sure you have `dconf`
  - for NixOS specifically: `programs.dconf.enable = true;` (maybe it should be enabled by default for plasma5, just like e.g. kde-gtk-config is?)
- run `dconf read /org/gnome/desktop/interface/gtk-theme` to confirm that it is in fact incorrect
- go in System Settings and set the Application Style GTK theme *again*
