From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sshd: Specify connection parameters for configuration validation
Date: Tue, 19 Sep 2023 15:54:12 +0000
Message-ID: <256090.c1725937968@nixpkgs.nixlore.dev>
In-Reply-To: <256090@nixpkgs.nixlore.dev>
References: <256090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256090#issuecomment-1725937968
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me!

Re two derivations for one config: It might be possible to generate the settings-based config as text with `lib.generators`, but from a first glance I couldn't figure out how.  One could probably just copy the code from `pkgs/pkgs-lib/formats.nix`, though.

I think the `|| exit 1` are not needed -- `runCommand` should fail by itself if a command fails.
