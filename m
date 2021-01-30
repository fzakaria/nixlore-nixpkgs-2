From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud fresh install - Error: Command "upgrade" is not defined.
Date: Sat, 30 Jan 2021 15:21:05 +0000
Message-ID: <111175.c770227519@nixpkgs.nixlore.dev>
In-Reply-To: <111175@nixpkgs.nixlore.dev>
References: <111175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111175#issuecomment-770227519
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't look like the builds of nextcloud and postgres are cleaned up completely, which is where it looks like this problem is coming from. Specifically, I had built nextcloud and postgres several times while I worked out the configuration settings I wanted. It turns out there were nextcloud and postgres folders in `/var/lib` that still remained after I uninstalled both apps. Removing those two folders, then reinstalling these programs via nix fixed the error for me.
