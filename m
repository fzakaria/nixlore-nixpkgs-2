From: "KataFF" <KataFF@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: octave: editor default color scheme has terrible contrast if system is using dark mode
Date: Wed, 11 Oct 2023 15:38:52 +0000
Message-ID: <215747.c1757980975@nixpkgs.nixlore.dev>
In-Reply-To: <215747@nixpkgs.nixlore.dev>
References: <215747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215747#issuecomment-1757980975
X-GitHub-Login: KataFF
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any links to upstream reports / other distros' bug tracker are appreciated.

Sorry, commented here since this is the only relevant thread that came up when googling this issue. I solved poor contrast and I think I identified where the problem lies - Kvantum (the Qt5 theme library/framework) does not automatically synchronize light/dark themes with GNOME built-in light/dark mode (I don't even see an option for this) - so perhaps this is an issue for GNOME/Kvantum as upstream? 

Once the theme is manually changed from light to dark (or opposite) in `kvantummanager`, the Octave's 'kvantum' GUI theme follows suit once default styles are reloaded in Edit > Preferences... > Editor > "Reload default styles". The text contrast is still quite poor, but that's probably more of the Octave's default themes issue itself and hence should be reported there.
I am short on time lately to report this with due diligence in aforementioned repos, so relevant issues are welcome (just pls link here).
