From: "virchau13" <virchau13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pentablet: Unify packages?
Date: Sat, 06 Jan 2024 10:47:35 +0000
Message-ID: <213263.c1879635079@nixpkgs.nixlore.dev>
In-Reply-To: <213263@nixpkgs.nixlore.dev>
References: <213263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213263#issuecomment-1879635079
X-GitHub-Login: virchau13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sochotnicky I'm testing your PR right now, and it appears that /usr/lib/pentablet is still modified when the user changes the settings in the driver GUI. Seems that we need to bind-mount `/usr` in the FHS env to a writable directory. Perhaps `/var/lib/xp-pentablet`?

We'll also need to make this into a NixOS module to support the udev rules.
