From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AWS Client VPN for Linux
Date: Sat, 26 Jun 2021 18:08:20 +0000
Message-ID: <128022.c869040864@nixpkgs.nixlore.dev>
In-Reply-To: <128022@nixpkgs.nixlore.dev>
References: <128022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128022#issuecomment-869040864
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've started working on this [here](https://github.com/mcwitt/nixpkgs/tree/aws-client-vpn-init) but am running into a few issues with patching the binaries (I've been trying various methods [here](https://unix.stackexchange.com/questions/522822/different-methods-to-run-a-non-nixos-executable-on-nixos/522823#522823)). I'm pretty new to contributing to nixpkgs (and this is my first attempt at packaging a binary), so I'd really appreciate advice from someone with more experience.

So far I've found that the `autoPatchelfHook` method doesn't appear to work: it doesn't seem to recognize the dependency on `icu`, and the resulting binary immediately terminates with `Process terminated. Couldn't find a valid ICU package installed on the system.`. I've had more success with either

- manually patching the `.so` files and executables with `patchelf` (in addition to the deps that `autoPatchelf` picks up, I also need to include `gtk3` and `icu` in the library path passed to `--set-rpath`)
- using `buildFHSUserEnv`

but both of these methods result in a binary that immediately shows a dialog `There was a problem. Please report the issue.` with nothing logged to the terminal or to `~/.nix-profile/var/log` as far as I can tell.

I'll keep plugging away at this, but feel free to advise / take over if you have more experience :slightly_smiling_face:
