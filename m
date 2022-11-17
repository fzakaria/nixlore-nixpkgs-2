From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv-unwrapped: 0.34.1 -> 0.35.0
Date: Thu, 17 Nov 2022 23:44:14 +0000
Message-ID: <201367.c1319356087@nixpkgs.nixlore.dev>
In-Reply-To: <201367@nixpkgs.nixlore.dev>
References: <201367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201367#issuecomment-1319356087
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This borked MPV for me: https://github.com/mpv-player/mpv/issues/10859 (this was linked in the original PR https://github.com/NixOS/nixpkgs/pull/200914#issuecomment-1312827576)

```console
$ mpv path/to/file.ogg
 (+) Audio --aid=1 (vorbis 2ch 44100Hz)
[ao/pipewire] Could not connect to context '(null)': Host is down!
'!impl->polling' failed at ../spa/plugins/support/loop.c:872 impl_clear()
fish: Job 1, 'mpv path/to/file.ogg' terminated by signal SIGABRT (Abbruch)
```

I'm not using pipewire on my system, so I assume the new `pipewireSupport ? stdenv.isLinux` is causing this.
