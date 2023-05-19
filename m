From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: spotify: can't play local tracks
Date: Fri, 19 May 2023 18:11:57 +0000
Message-ID: <232869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232869
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

You can browse files and it'll show them but playing a song (in my case an MP3 file) results in this error:
```
Spotify can't play this right now. If you have the file on your computer you can import it.
```
On the next start, the song is greyed out.

I've `strace`d it and it seems to try (and fail?) to load libavcodec. That might be why. `ffmpeg` is in spotify's library path but somehow it's not loading. Investigating now.

### Notify maintainers

@edolstra @ftrvxmtrx @sheenobu @timokau @ma27

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/232869
