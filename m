From: "ivanbrennan" <ivanbrennan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsa-lib: 1.2.5.1 -> 1.2.6.1
Date: Sat, 29 Jan 2022 03:09:31 +0000
Message-ID: <154276.c1024819152@nixpkgs.nixlore.dev>
In-Reply-To: <154276@nixpkgs.nixlore.dev>
References: <154276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154276#issuecomment-1024819152
X-GitHub-Login: ivanbrennan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@L-as This change has left me unable to run any alsa utils, apparently because alsa-plugin-conf-multilib.patch was removed. That also appears to be what caused the failure @Artturin described in https://github.com/NixOS/nixpkgs/pull/151357#pullrequestreview-839502849 .

What's the right way to address this? cc @nathanielbaxter 

Here are a few examples of the errors I'm getting:
```
$ alsactl monitor default
alsa-lib control.c:1464:(snd_ctl_open_conf) Unknown field libs
Cannot open ctl default
```
```
$ alsamixer
ALSA lib control.c:1464:(snd_ctl_open_conf) Unknown field libs
cannot open mixer: Invalid argument
```
```
$ speaker-test -t wav -c 2

speaker-test 1.2.6

Playback device is default
Stream parameters are 48000Hz, S16_LE, 2 channels
WAV file(s)
ALSA lib pcm.c:2576:(snd_pcm_open_conf) Unknown field libs
Playback open error: -22,Invalid argument
```
