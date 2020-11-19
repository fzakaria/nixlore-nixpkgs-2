From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: password-store forces to use dmenu.
Date: Thu, 19 Nov 2020 10:09:15 +0000
Message-ID: <104249.c730267938@nixpkgs.nixlore.dev>
In-Reply-To: <104249@nixpkgs.nixlore.dev>
References: <104249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104249#issuecomment-730267938
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, just took a brief look at `rofi-pass`: it seems as this is only using `pass`, but not `passmenu`. Therefore it should be sufficient in your case to modify `pass` in e.g. an overlay to disable X11 support (`pass.override { x11Support = false; }`) and install `rofi-pass` as well.
