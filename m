From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd confinement does not work well with UMask=0077 + non-root user
Date: Sat, 27 Nov 2021 16:48:03 +0000
Message-ID: <147599.c980697930@nixpkgs.nixlore.dev>
In-Reply-To: <147599@nixpkgs.nixlore.dev>
References: <147599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147599#issuecomment-980697930
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Am I correct in my assumption that this leads to the `umask` being applied to *only* the leading directories but not the last component of each bind mount? If yes, then does it make a difference if we eg. use `TemporaryFileSystem = [ "/" "/nix/store" ];` or even uglier: `TemporaryFileSystem = [ "/" "/nix" "/nix/store" ];`?
