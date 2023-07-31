From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.pkgs.pex vendoring fails
Date: Mon, 31 Jul 2023 22:49:46 +0000
Message-ID: <246448.c1659295223@nixpkgs.nixlore.dev>
In-Reply-To: <246448@nixpkgs.nixlore.dev>
References: <246448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246448#issuecomment-1659295223
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jsirois wow, that was fast! :)

Should be able to emulate in a container or almost anywhere you can get a recent nix with flakes enabled running. Let me know if can assist you with that! (contact info in profile)

>  but I expect the workaround for now is to set PEX_ROOT somewhere writable. Pex does try to detect the default ~/.pex is unwritable and fall back to tmp, but perhaps all these measures are foiled in this environment.

Many environment variables like `PATH` and `PYTHONPATH` are different when run via nix (symlinks to /nix/store), but "~/" and other filesystems are not namespaced or sandboxed in any way here. ~/.pex is writable by my user.

I've tried with PEX_ROOT set, but that didn't incfluence the output. Going to have another look tomorrow, but it's quite late already here in CEST.

```
mkdir -p ./pex_root && PEX_ROOT=$(PWD)/pex_root PEX_VERBOSE=9 nix shell nixpkgs#python3.pkgs.pex -c pex
```
