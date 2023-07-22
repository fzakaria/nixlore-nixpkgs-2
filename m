From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `/run/wrappers` not mounted when `boot.initrd.systemd.enable = true`
Date: Sat, 22 Jul 2023 19:20:37 +0000
Message-ID: <244737.c1646654441@nixpkgs.nixlore.dev>
In-Reply-To: <244737@nixpkgs.nixlore.dev>
References: <244737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244737#issuecomment-1646654441
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so I have booted this configuration (without the activation script) two more times, and it seems that the activation script was a red herring: I am back to the same issue as in the initial description.

So apparently the activation script that I had has nothing to do with the `/run/wrappers` mounting issue. 

I'm guessing this also means that the boot failure I experienced before is probabilistic and apparently, not easy to reproduce given that I only experienced this failure once in about 10 boots total that I've done so far with systemd in initrd.

By the way, even though `/run/wrappers` is not mounted automatically, I am able to manually fix the issue by logging in as root and then running `/run/current-system/activate`, but of course, this is not really what a user should have to do.
