From: "fonnyx" <fonnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmw: 0.47.0 -> 0.48.0
Date: Sun, 30 Jul 2023 11:21:10 +0000
Message-ID: <245433.c1657113203@nixpkgs.nixlore.dev>
In-Reply-To: <245433@nixpkgs.nixlore.dev>
References: <245433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245433#issuecomment-1657113203
X-GitHub-Login: fonnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tried running openmw-cs but it crashes with a fatal error: qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""

I suspect the problem is

```nix
# If not set, OSG plugin .so files become shell scripts on Darwin.
dontWrapQtApps = true;
```

If I add

```nix
postInstall = ''
  wrapQtApp $out/bin/openmw-cs
  wrapQtApp $out/bin/openmw-launcher
  wrapQtApp $out/bin/openmw-wizard
'';
```

then openmw-cs etc. appear to work on x86_64-linux.
