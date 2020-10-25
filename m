From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-cbindgen: 0.14.4 -> 0.15.0
Date: Sun, 25 Oct 2020 12:50:45 +0000
Message-ID: <101326.c716143120@nixpkgs.nixlore.dev>
In-Reply-To: <101326@nixpkgs.nixlore.dev>
References: <101326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101326#issuecomment-716143120
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is most likely the change that now "causes" build failures on Hydra for `thunderbird`, `firefox` and `firefox-esr`.  I haven't managed to reproduce it locally, but there have been many failures on Hydra, e.g. https://hydra.nixos.org/build/128742086#tabs-buildsteps

The several logs I've seen all stop somewhere when compiling `[libloading 0.5.2]` &ndash; and then they time out after 2h of silence.  _(For these cases it's a bit unfortunate that Nix and Hydra can't keep more than one log for any `*.drv`.)_


@andir: perhaps we can revert for now, but overall I'm not sure what to do next (e.g. how to debug it).
