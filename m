From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nwg-launchers: no icons shown
Date: Wed, 26 Jan 2022 16:49:13 +0000
Message-ID: <152761.c1022388487@nixpkgs.nixlore.dev>
In-Reply-To: <152761@nixpkgs.nixlore.dev>
References: <152761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152761#issuecomment-1022388487
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin thanks for having a look into this. With home manager the paths seems to be a little bit different:

```strace
openat(AT_FDCWD, "/run/current-system/sw/share/applications/spotify.desktop", O_RDONLY) = 13
read(13, "[Desktop Entry]\nType=Application"..., 8191) = 238
read(13, "", 8191)                      = 0
write(2, "ERROR: ", 7ERROR: )                  = 7
write(2, "Failed to load icon '", 21Failed to load icon ')   = 21
write(2, "spotify-client", 14spotify-client)          = 14
write(2, "': ", 3': )                      = 3
write(2, "Icon 'spotify-client' not presen"..., 50Icon 'spotify-client' not present in theme Adwaita) = 50
write(2, "\n", 1
)                       = 1
openat(AT_FDCWD, "/usr/share/pixmaps/spotify-client", O_RDONLY) = -1 ENOENT (No such file or directory)
write(2, "ERROR: ", 7ERROR: )                  = 7
write(2, "Failed to load icon '", 21Failed to load icon ')   = 21
write(2, "spotify-client", 14spotify-client)          = 14
write(2, "': ", 3': )                      = 3
write(2, "Failed to open file \342\200\234/usr/shar"..., 86Failed to open file “/usr/share/pixmaps/spotify-client”: No such file or directory) = 86
```
