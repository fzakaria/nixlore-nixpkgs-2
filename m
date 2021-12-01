From: "kciredor" <kciredor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: User management: passwordFile does not work as advertised on current stable NixOS
Date: Wed, 01 Dec 2021 14:40:31 +0000
Message-ID: <148044.c983706769@nixpkgs.nixlore.dev>
In-Reply-To: <148044@nixpkgs.nixlore.dev>
References: <148044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148044#issuecomment-983706769
X-GitHub-Login: kciredor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes thanks @OPNA2608, passwordFile =  "/etc/nixos/secrets/password-user.txt" does not work during install for me. It results in the '!' "hash" in /etc/shadow.

I have symlinked /mnt/etc/nixos to /mnt/home/user/something/nixos during install (after install I update the target of the symlink omitting /mnt prefix). Using the actual target file to ensure symlinks are not to blame does not work either: "/mnt/home/user/something/nixos/password-user.txt".

But omitting /mnt again using the target file resulting in "/home/user/something/nixos/password-user.txt" works during nixos-install! So... symlinks are interfering during install?

_Perhaps passwordFile does not follow symlinks during nixos-install, and does follow them during nixos-rebuild?_ Or it's trying to remove the /mnt prefix of the symlink target?

I'm likely not the only one who symlinks /etc/nixos to a user directory containing a git repo, combined with using passwordFile.
