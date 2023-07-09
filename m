From: "RobbieGM" <RobbieGM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwig-studio5: init at 5.0
Date: Sun, 09 Jul 2023 04:07:28 +0000
Message-ID: <240537.c1627597327@nixpkgs.nixlore.dev>
In-Reply-To: <240537@nixpkgs.nixlore.dev>
References: <240537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240537#issuecomment-1627597327
X-GitHub-Login: RobbieGM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I should mention that I'm having trouble using yabridge'd plugins with this change. It might be worth checking if this is a problem in the package, though it could be a yabridge problem too:
```com.bitwig.base.io.Jmb: com.bitwig.flt.library.metadata.reader.exception.CouldNotReadMetadataException: could not read metadata: com.bitwig.flt.library.metadata.reader.exception.CouldNotReadMetadataException: could not read metadata: Failed to load VST 3 plug-in /home/unfree/.vst3/yabridge/Kontakt.vst3: /usr/lib/x86_64-linux-gnu/libc.so.6: version `GLIBC_2.36' not found (required by /nix/store/9rk5pzhnw4sd0x25nwvi2cj7jwmc48k5-gcc-12.3.0-lib/lib64/libstdc++.so.6)```
To reproduce:
1. `nix shell github:Philipp-M/nixpkgs/bitwig-studio5#bitwig-studio5 --impure`
2. `bitwig-studio`, and load some plugins with yabridge
My nixos channel is unstable. `ldd --version` is 2.37.0, using latest yabridge (5.0.5). To anyone following this thread, please let me know whether or not you encounter this error too.
