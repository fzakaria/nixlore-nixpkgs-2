From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox 82 and firefox-bin 82 do not run under Wayland when LTO is enabled
Date: Sat, 24 Oct 2020 16:46:58 +0000
Message-ID: <101429.c715986666@nixpkgs.nixlore.dev>
In-Reply-To: <101429@nixpkgs.nixlore.dev>
References: <101429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101429#issuecomment-715986666
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Sorry for the delay, I will investigate this.~~
I got around to digging into this. The issue seems to be that `libwayland-client.so`'s symbols are not being found. `libmozwayland.so` is supposed to be a sort of wrapper which provides them by dlopen or some other run-time magic and for some reason it is not. One can however set `LD_PRELOAD` with `libwayland-client.so` to work around this. At this time I have not come up with a proper solution but I am still looking into this.
