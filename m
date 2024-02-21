From: "ErrorNoInternet" <ErrorNoInternet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: AstrillVPN
Date: Wed, 21 Feb 2024 13:06:36 +0000
Message-ID: <247071.c1956613244@nixpkgs.nixlore.dev>
In-Reply-To: <247071@nixpkgs.nixlore.dev>
References: <247071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247071#issuecomment-1956613244
X-GitHub-Login: ErrorNoInternet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got a bit further today and started working on a module for it, but I haven't been able to connect even after adding the setuid bit to `astrill` and giving the `cap_net_admin,cap_net_raw+ep` capabilities to `asproxy` (which is what the sh installer does).

`asproxy` keeps saying "This program cannot be called directly" even when `astrill` is the one invoking it. I tried reverse engineering the check and patched a few instructions out of the binary (which successfully removed the check) but it still doesn't appear to connect correctly (maybe because it's confused about being called `.asproxy-wrapped` and being ran as a symlink from `/run/wrappers/bin`)

I also noticed that `asproxy --init` (invoked by `astrill` when you connect) is copying `liblsp.so` to `/lib` and making a bunch of folders there, while also adding it to `/etc/ld.so.preload`, which is extremely suspicious (every single app you run will have `liblsp.so` injected into it; they even have a `/etc/lsp.exclude` to exclude apps that break; and the Astrill installers disable SELinux) but it doesn't seem to do any harm. Probably a [layered service provider](https://en.wikipedia.org/wiki/Layered_Service_Provider) (but Linux? can't seem to find any documentation).

https://github.com/ErrorNoInternet/nixpkgs/tree/astrillvpn

`services.astrillvpn.enable = true;`
Doesn't connect yet, but feel free to experiment. You'll need `--noasproxycheck` when invoking `astrill`.

(**not** ready for upstreaming yet, I'm directly including the deb package (they're putting downloads behind a login page so I can't curl it from Nix, but we do have [`requireFile`](https://github.com/NixOS/nixpkgs/blob/6a2c73031a48752e247beab5c8a297cb6c01266b/pkgs/build-support/trivial-builders.nix#L420)), it's not properly formatted, not following commit conventions, blah blah)
