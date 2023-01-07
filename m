From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore: 3.6.2 -> 4.0.1
Date: Sat, 07 Jan 2023 11:47:39 +0000
Message-ID: <206559.c1374453480@nixpkgs.nixlore.dev>
In-Reply-To: <206559@nixpkgs.nixlore.dev>
References: <206559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206559#issuecomment-1374453480
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the build / some plugin loader is trying to be too clever here. Even after compiling with:
```
alsa-pipe = symlinkJoin { name = "pipe-alsa"; paths = [ pipewire alsa-lib ]; };
```
as a dependency, the error is the same and points straight to the non-existent `/nix/store/...-alsa-lib-1.2.7.2/lib/alsa-lib/libasound_module_pcm_pipewire.so`
