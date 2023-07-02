From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix stagesNative
Date: Sun, 02 Jul 2023 10:03:22 +0000
Message-ID: <241025.c1616567374@nixpkgs.nixlore.dev>
In-Reply-To: <241025@nixpkgs.nixlore.dev>
References: <241025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241025#issuecomment-1616567374
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe `--option sandbox false` has no effect for me on `NixOS`.  On the other hand I fail to see how `stagesNative` gets activated in `nixpkgs`. Looking at `pkgs/stdenv/default.nix` I would expect your system to trigger `localSystem.isLinux then stagesLinux`:

```nix
  if crossSystem != localSystem || crossOverlays != [] then stagesCross
  else if config ? replaceStdenv then stagesCustom
  else if localSystem.isLinux then stagesLinux
  else if localSystem.isDarwin then stagesDarwin
  else # misc special cases
  { # switch
    x86_64-solaris = stagesNix;
    i686-cygwin = stagesNative;
    x86_64-cygwin = stagesNative;
    x86_64-freebsd = stagesFreeBSD;
  }.${localSystem.system} or stagesNative
```
