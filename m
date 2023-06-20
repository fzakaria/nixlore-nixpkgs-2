From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sway test flaky, blocks channel updates
Date: Tue, 20 Jun 2023 21:35:03 +0000
Message-ID: <238642.c1599594697@nixpkgs.nixlore.dev>
In-Reply-To: <238642@nixpkgs.nixlore.dev>
References: <238642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238642#issuecomment-1599594697
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both https://hydra.nixos.org/build/224824334/log/tail and https://hydra.nixos.org/build/224439713/log/tail failed consistently at this point:
```
machine: sending key 'alt-ret'
(finished: sending key 'alt-ret', in 0.01 seconds)
machine: waiting for alice@machine to appear on screen
```

So it looks like either `alacritty` doesn't start when using the Wayland backend or the font rendering is broken then (with the X11 backend (XWayland) the test succeeds).
