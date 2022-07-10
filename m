From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 22.05 (rev 71d7a4c037) VirtualBox 6.1.34 fails to bulid on hardened kernel
Date: Sun, 10 Jul 2022 14:30:48 +0000
Message-ID: <180877.c1179739806@nixpkgs.nixlore.dev>
In-Reply-To: <180877@nixpkgs.nixlore.dev>
References: <180877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180877#issuecomment-1179739806
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Yarny0 thank you very much for your analysis and quick reply.

Until the last flake update, I could use VirtualBox with a hardened kernel without any problems. I can't remember whether VirtualBox was compiled on my machine of came already build form the NixOS cache though.

Before this update I was using NixOS on d17a56d90ecbd1b8fc908d49598fb854ef188461 that had:

- VirtualBox 6.1.30
- Hardened Kernel 5.16.47

Now, I have tried again to install VirtualBox, and apparently hydra has built the package and I can download it from the cache.

Apparently I can *run* VirtualBox on my hardened kernel but I *cannot* build it.

Not sure whether it's possible to add a warning/failure when someone tries to *build* the derivation on a hardened kernel, but just be silent if a substitution from the cache is found?

Anyway, I think we can close this issue.
