From: "samdoshi" <samdoshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squeezelite: 1.9.6.1196 -> 1.9.8.1344
Date: Tue, 09 Feb 2021 15:32:44 +0000
Message-ID: <112517.c776026694@nixpkgs.nixlore.dev>
In-Reply-To: <112517@nixpkgs.nixlore.dev>
References: <112517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112517#issuecomment-776026694
X-GitHub-Login: samdoshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank so much for doing this, I'm afraid I've been somewhat busy with homeschooling, etc, for quite a while, and just haven't had time.

I've built the code with `nix-review` and have listened to some music with the resulting binary. All good.

I've you're at all interested (and have the time) you could think about adding a `pulseaudio` version?

This is the option you need `OPTS += -DPULSEAUDIO`, plus upstream renames the binary too ([see here](https://github.com/ralph-irving/squeezelite/blob/master/Makefile.pulse)).

Maybe something like this:

```
{ lib
, ...
, audioBackend ? "alsa"
, alsaLib
, libpulseaudio
, ...
}:
```

```
buildInputs = ...
    ++ optional (audioBackend == "alsa") alsaLib
    ++ optional (audioBackend == "pulseaudio") libpulseaudio;

OPTS = ...
EXECUTABLE = ...
```

```
squeezelite = callPackage ../applications/audio/squeezelite { };
squeezelite-pulse = squeezelite.override { audioBackend = "pulseaudio"; };
```

Feel free to ignore, or do it in a completely different way!
