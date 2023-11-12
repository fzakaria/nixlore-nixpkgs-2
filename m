From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: godot / godot4 alsa-lib missing shared library libasound_module_pcm_pipewire.so
Date: Sun, 12 Nov 2023 14:53:05 +0000
Message-ID: <212141.c1807150235@nixpkgs.nixlore.dev>
In-Reply-To: <212141@nixpkgs.nixlore.dev>
References: <212141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212141#issuecomment-1807150235
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is in alsa-utils:

```
$ nix-shell -p alsa-utils --run 'aplay any-sound.wav'
ALSA lib dlmisc.c:337:(snd_dlobj_cache_get0) Cannot open shared library libasound_module_pcm_pipewire.so (/nix/store/4vpj5g0cprbybn6k29rzf1108az9a1ii-alsa-lib-1.2.9/lib/alsa-lib/libasound_module_pcm_pipewire.so: cannot open shared object file: No such file or directory)
aplay: main:834: audio open error: No such device or address
```
