From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd confinement does not work well with UMask=0077 + non-root user
Date: Sat, 27 Nov 2021 23:16:27 +0000
Message-ID: <147599.c980804504@nixpkgs.nixlore.dev>
In-Reply-To: <147599@nixpkgs.nixlore.dev>
References: <147599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147599#issuecomment-980804504
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aszlig this actually works!

`TemporaryFileSystem = [ "/" "/nix/store" ];` didn't work, same error with /nix being inaccessible
`TemporaryFileSystem = [ "/" "/nix" "/nix/store" ];` worked
I'm concerned setting umask will fail for other paths if a user adds other bind mounts, but that's a valid workaround.

I've been able to reproduce with just systemd-run and e.g. /usr/bin, I'll open an upstream issue to see what they think about it.
It doesn't seem natural that automatically created directories and temporaryfilesystems fall under different mode.
