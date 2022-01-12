From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update Monitor (0.12.0)
Date: Wed, 12 Jan 2022 11:33:37 +0000
Message-ID: <154578.c1010948749@nixpkgs.nixlore.dev>
In-Reply-To: <154578@nixpkgs.nixlore.dev>
References: <154578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154578#issuecomment-1010948749
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just also have a try on this, fails with `undefined reference to symbol 'XextAddDisplay'`.

Actually I have no idea what happened so I just opened https://github.com/stsdc/monitor/issues/292, downstream workaround should be something like `NIX_LDFLAGS = "-lXext";`, actually this seems to work, builds and launches.

https://user-images.githubusercontent.com/20080233/149166820-3bd268d1-ec38-481b-b8ae-6c44d5f0e2a3.png

Also I noticed that we maybe need `"-Dindicator-wingpanel=enabled"` in `mesonFlags`, haven't tested yet.
