From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: nixos-rebuild fails with memory allocation for gzip -d
Date: Tue, 25 May 2021 16:21:47 +0000
Message-ID: <124215.c848020856@nixpkgs.nixlore.dev>
In-Reply-To: <124215@nixpkgs.nixlore.dev>
References: <124215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124215#issuecomment-848020856
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> An even easier workaround is to just roll back your NixOS version to one without broken nix-daemon.

Only reason I didn't do that is because I deleted my previous generations yesterday :sweat_smile:

> I'm getting a ./configure: /bin/sh: bad interpreter: No such file or directory even when running with --option extra-sandbox-paths ... for different derivations (currently lucidatypewriter)

hmm, so that's the exact error that I got _before_ I used the `extra-sandbox-paths` option. Does your `<bash-derivaton>` contain a full path to `sh` living in the nix/store? For example, mine was:
`"/bin/sh=/nix/store/fgbzvd4c6nly9m4dpczrxybdpkm8mnk3-bash-interactive-4.4-p23/bin/sh"`
