From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore: 3.6.2 -> 4.0.1
Date: Sat, 07 Jan 2023 11:30:34 +0000
Message-ID: <206559.c1374448370@nixpkgs.nixlore.dev>
In-Reply-To: <206559@nixpkgs.nixlore.dev>
References: <206559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206559#issuecomment-1374448370
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I'm not sure if this is something that should work by default, but it turns out musescore tries to open the library from a wrong path. The error is:
```
ALSA lib dlmisc.c:337:(snd_dlobj_cache_get0) Cannot open shared library libasound_module_pcm_pipewire.so (/nix/store/l3m7axrj699nx4j024sb0dw0215alsd1-alsa-lib-1.2.7.2/lib/alsa-lib/libasound_module_pcm_pipewire.so: cannot open shared object file: No such file or directory)
```
But that path does not exist. The module is in `/nix/store/...-pipewire-0.3.63-lib/lib/alsa-lib/libasound_module_pcm_pipewire.so` instead. (pipewire package is listed in deps)

I'll try a joined alsa+pipewire merged dependency and see if that works at all, before doing something nicer.
