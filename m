From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS boots to tty1 instead of graphical session
Date: Mon, 04 Sep 2023 17:43:07 +0000
Message-ID: <251974.c1705573906@nixpkgs.nixlore.dev>
In-Reply-To: <251974@nixpkgs.nixlore.dev>
References: <251974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251974#issuecomment-1705573906
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce the starting on the wrong tty, with the default x11 greeter only, but the switching still works (albeit quite slowly, it takes almost 10 seconds sometimes). It seems there is an upstream issue about the wrong tty issue too: https://github.com/sddm/sddm/issues/1650. Could you also try the x11-user greeter (`services.xserver.displayManager.sddm.settings.General.DisplayServer = "x11-user"`) and report whether that works? It seems to be unaffected by the tty issue on my system.
