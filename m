From: "impartialgrudge" <impartialgrudge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Spotify clients cannot find spotify daemon
Date: Mon, 02 May 2022 15:57:46 +0000
Message-ID: <171278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171278
X-GitHub-Login: impartialgrudge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
[spotify-tui](https://github.com/Rigellute/spotify-tui) cannot find the spotifyd service, rendering it unable to play music.

### Steps To Reproduce
Steps to reproduce the behavior:

1. Enable the `spotifyd` service in configuration.nix and rebuild.
2. Edit `~/.config/spotifyd/spotifyd.conf` to include information required by spotifyd
3. Install, run, and complete the spotify-tui setup.
4. Check devices by dressing `D`, but spotifyd cannot be found, nor can it play music

### Expected behavior
I expect spotify-tui to find spotifyd and play music

### Screenshots
![image](https://user-images.githubusercontent.com/28985840/166238102-6d92e106-bf65-4a59-b1e3-03e074e2434d.png)

### Additional context
With [spotify-qt](https://github.com/kraxarn/spotify-qt), I had the personal problem of being unable to find the daemon, like [where the maintainer said it should be](https://github.com/kraxarn/spotify-qt/issues/26#issuecomment-678826942) - rendering it also unable to play music. Possibly NixOS is putting the daemon at a different path, and not telling either of the apps where it actually is. I have*
 also verified `spotifyd.service` is running.

### Notify maintainers
@anderslundstedt

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.34, NixOS, 22.05 (Quokka), 22.05.20220426.e10da1c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0pre20220411_f7276bc`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/171278
