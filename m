From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud: config is seemingly garbage-collected
Date: Mon, 10 Jul 2023 08:17:08 +0000
Message-ID: <169733.c1628467804@nixpkgs.nixlore.dev>
In-Reply-To: <169733@nixpkgs.nixlore.dev>
References: <169733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169733#issuecomment-1628467804
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@makefu was it also a GC? If so, can you please check with `nix why-depends` if one of your installed system profiles references the config store-path in question (I somehow doubt that the GC is at fault, but let's rule it out anyways).

Where did the broken symlink of `override.config.php` point to anyways? The same store-path as it does now after removing and rerunning `nextcloud-setup`? Or a different one? One theory I have is

* deploy with (slightly) changed `override.config.php`
* `nextcloud-setup` is for some reason not reexecuted -> `override.config.php` is not updated
* profile with old `override.config.php` is old enough to get GCed
* because the symlink was never updated in `/var/lib/nextcloud/config`, it's dead now
