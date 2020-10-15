From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: add libxkbcommon+wayland for ozone/wayland
Date: Thu, 15 Oct 2020 19:39:00 +0000
Message-ID: <97201.c709548352@nixpkgs.nixlore.dev>
In-Reply-To: <97201@nixpkgs.nixlore.dev>
References: <97201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97201#issuecomment-709548352
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@colemickens I also couldn't get it to work properly :o

But I just tested this again with https://github.com/NixOS/nixpkgs/commit/a667bc7ae11fa88aaca70a084ac769f1876b52a6 (since M87 is now in the beta channel) and on my test system it does work now :tada:; at least once per boot (don't ask me why... I didn't look into it but from the printed messages it might somehow mess up some internal state of the kernel driver?).
I tested `google-chrome-beta` under Sway with `xwayland disable`. It still prints a lot of error messages due to the lack of X11 and according to `chrome://gpu/` it was falling back to software rendering (though it didn't feel any slower; but then again I don't remember ever testing software rendering on that machine) but the browsing experience seemed pretty normal from a quick test (a web GL demo did work and I could even watch 4K YT videos).
