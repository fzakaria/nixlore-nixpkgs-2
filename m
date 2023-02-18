From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to remote cross-build NixOS configuration from computer to Raspberry Pi using nixos-rebuild
Date: Sat, 18 Feb 2023 11:36:22 +0000
Message-ID: <216930.c1435649005@nixpkgs.nixlore.dev>
In-Reply-To: <216930@nixpkgs.nixlore.dev>
References: <216930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216930#issuecomment-1435649005
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the cause of my problem:

In the `configuration.nix`, I used `boot.loader.raspberryPi.enable = true`.
However, I did not see that there was a `boot.loader.raspberryPi.version` option, and the problem is that this version defaults to `2`.
Setting this to `3` (the version of my Raspberry Pi) fixed the problem.

Closing the issue.

*Also for those interested, the `--build-host localhost` is not needed for the build to happen in the computer, and gave me an error as the port 22 was not opened*
