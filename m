From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.kivy: init at 2.0.0
Date: Mon, 23 Nov 2020 18:33:46 +0000
Message-ID: <104694.c732347760@nixpkgs.nixlore.dev>
In-Reply-To: <104694@nixpkgs.nixlore.dev>
References: <104694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104694#issuecomment-732347760
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For Kivy itself I think you're likely to also need pkg-config:

```
WARNING: A problem occurred while running pkg-config --libs --cflags gstreamer-1.0 (code 127)

b'/nix/store/516z50fm1jbpcl32qnzy7kynrh0vl22w-bash-4.4-p23/bin/sh: pkg-config: command not found\n'

WARNING: A problem occurred while running pkg-config --libs --cflags sdl2 SDL2_ttf SDL2_image SDL2_mixer (code 127)

b'/nix/store/516z50fm1jbpcl32qnzy7kynrh0vl22w-bash-4.4-p23/bin/sh: pkg-config: command not found\n'

WARNING: A problem occurred while running pkg-config --libs --cflags pangoft2 (code 127)

b'/nix/store/516z50fm1jbpcl32qnzy7kynrh0vl22w-bash-4.4-p23/bin/sh: pkg-config: command not found\n'

ERROR: Dependency for context.pyx not resolved: config.pxi
```

(I think you want pkg-config, not pkgconfig in nativeBuildInputs?)
