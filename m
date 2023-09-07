From: "aaronpkelly" <aaronpkelly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mpv will not start due to missing libmujs.dylib in the /usr/local/lib folder
Date: Thu, 07 Sep 2023 16:18:10 +0000
Message-ID: <253882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253882
X-GitHub-Login: aaronpkelly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
mpv will not start because of a missing `./usr/local/lib/libmujs.dylib`

### Steps To Reproduce
Steps to reproduce the behavior:

1. Update channel, update packages, update home-manager:
```
$ sudo nix-channel --update
unpacking channels...
$ darwin-rebuild switch
building the system configuration...
user defaults...
...
configuring networking...
configuring keyboard...
$ home-manager switch
...
  /nix/store/61hdji4rw35a3s8mampys3qy8a6vh6sm-mpv-0.36.0
  /nix/store/vpi2x8z69f44irngwjgb8gmcapvcz1kb-mpv-0.36.0-dev
  /nix/store/s6jv44aa485zj6nviyw1q3ca9q9s86cf-mpv-0.36.0-man
  /nix/store/fkvzzyj7wc57n9pzkrrb6c48i16s9z7c-mpv-with-scripts-0.36.0
  /nix/store/2yqbbslbpq5nsim09lbija3hghai85q3-mujs-1.3.3
...
Creating home file links in /Users/aaronkelly
Activating onFilesChange
Activating setupLaunchAgents
```

2. start a completely new terminal instance, and try to run `mpv`:
```
$ mpv --version
dyld: Library not loaded: build/release/libmujs.dylib
  Referenced from: /nix/store/61hdji4rw35a3s8mampys3qy8a6vh6sm-mpv-0.36.0/bin/mpv
  Reason: image not found
[1]    18064 abort      mpv --version
```

3 . try to find the libmujs files in the nix store 
```
$ find / -name 'libmujs.dylib' 2>/dev/null
/nix/store/2yqbbslbpq5nsim09lbija3hghai85q3-mujs-1.3.3/lib/libmujs.dylib
/nix/store/j38dvlq5yzyqbxj16iychxm82a2w22q1-home-manager-path/lib/libmujs.dylib
/nix/store/r3q73gshmgyhx4kizrgl44mcxdgaiaml-mujs-1.3.3/lib/libmujs.dylib
```

4. Manually link the `libmujs.dylib` which was recently installed from the nix store into `/usr/local/lib':
```
ln -s /nix/store/2yqbbslbpq5nsim09lbija3hghai85q3-mujs-1.3.3/lib/libmujs.dylib /usr/local/lib/libmujs.dylib
```

And now, `mpv` works as expected:
```
$ mpv --version
mpv 0.36.0 Copyright © 2000-2023 mpv/MPlayer/mplayer2 projects
 built on Tue Jan 01 12:00:00 1980
FFmpeg version: 5.1.3
FFmpeg library versions:
   libavutil       57.28.100
   libavcodec      59.37.100
   libavformat     59.27.100
   libswscale      6.7.100
   libavfilter     8.44.100
   libswresample   4.7.100
```

### Expected behavior
mpv works when installing it using home-manager

### Additional context
I first discovered a solution using the brew package manager. When I saw I had a problem, I tried `brew install mujs`, and tested mpv after the installation. It worked.

I then searched all the locations where brew put the files, and discovered that it was the `/usr/local/lib/libmujs.dylib` file which was the important one, which made mpv work.

### Notify maintainers

@AndersonTorres @fpletz @globin @Ma27 @tadeokondrak 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/253882
