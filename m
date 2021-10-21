From: "datMaffin" <datMaffin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [KDE] KIO/KApplicationTrader never seems to remember default?
Date: Thu, 21 Oct 2021 20:14:41 +0000
Message-ID: <104932.c948969345@nixpkgs.nixlore.dev>
In-Reply-To: <104932@nixpkgs.nixlore.dev>
References: <104932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104932#issuecomment-948969345
X-GitHub-Login: datMaffin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Ok I have a theory: nix-env forgets to create necessary folders in `.nix-profile`. (in this case it forgot the `application` folder):~ 

~Current theory: KDE seems to get confused when there are no intermediate folders after the `packages` folder.~

~I now believe that the installed applications are ~at fault by~ not adding in the (`application`) folder:~

Why are they put into a `packages` and not into an `application` folder?
* nextcloud-desktop: https://github.com/nextcloud/desktop/blob/4efe00fecaf88b587c6bcb75f1af17ba1fa12747/src/gui/CMakeLists.txt#L447-L448
  They put their mime info file directly into `packages`.
* GtkWave also has their stuff also directly in `packages`: https://sourceforge.net/p/gtkwave/code/HEAD/tree/gtkwave3-gtk3/share/mime/packages/

Error messages by SystemSettings5 when taking a look at "File Associations":
```
No file found for "application/vnd.gtkwave-ae2.xml" , even though the file appeared in a directory listing.
Either it was just removed, or the directory doesn't have executable permission...
("/home/user/.local/share/mime", "/nix/store/mm0q2dsggqirsmcvyrjzwk3fyw8w3syi-kcoreaddons-5.81.0-bin/share/mime", "/home/user/.nix-profile/share/mime", "/run/current-system/sw/share/mime")
No file found for "application/vnd.gtkwave-aet.xml" , even though the file appeared in a directory listing.
Either it was just removed, or the directory doesn't have executable permission...
("/home/user/.local/share/mime", "/nix/store/mm0q2dsggqirsmcvyrjzwk3fyw8w3syi-kcoreaddons-5.81.0-bin/share/mime", "/home/user/.nix-profile/share/mime", "/run/current-system/sw/share/mime")
No file found for "application/vnd.gtkwave-evcd.xml" , even though the file appeared in a directory listing.
Either it was just removed, or the directory doesn't have executable permission...
("/home/user/.local/share/mime", "/nix/store/mm0q2dsggqirsmcvyrjzwk3fyw8w3syi-kcoreaddons-5.81.0-bin/share/mime", "/home/user/.nix-profile/share/mime", "/run/current-system/sw/share/mime")
No file found for "application/vnd.gtkwave-fst.xml" , even though the file appeared in a directory listing.
Either it was just removed, or the directory doesn't have executable permission...
("/home/user/.local/share/mime", "/nix/store/mm0q2dsggqirsmcvyrjzwk3fyw8w3syi-kcoreaddons-5.81.0-bin/share/mime", "/home/user/.nix-profile/share/mime", "/run/current-system/sw/share/mime")
No file found for "application/vnd.gtkwave-ghw.xml" , even though the file appeared in a directory listing.
Either it was just removed, or the directory doesn't have executable permission...
("/home/user/.local/share/mime", "/nix/store/mm0q2dsggqirsmcvyrjzwk3fyw8w3syi-kcoreaddons-5.81.0-bin/share/mime", "/home/user/.nix-profile/share/mime", "/run/current-system/sw/share/mime")
No file found for "application/vnd.gtkwave-gtkw.xml" , even though the file appeared in a directory listing.
Either it was just removed, or the directory doesn't have executable permission...
("/home/user/.local/share/mime", "/nix/store/mm0q2dsggqirsmcvyrjzwk3fyw8w3syi-kcoreaddons-5.81.0-bin/share/mime", "/home/user/.nix-profile/share/mime", "/run/current-system/sw/share/mime")
No file found for "application/vnd.gtkwave-lx2.xml" , even though the file appeared in a directory listing.
Either it was just removed, or the directory doesn't have executable permission...
("/home/user/.local/share/mime", "/nix/store/mm0q2dsggqirsmcvyrjzwk3fyw8w3syi-kcoreaddons-5.81.0-bin/share/mime", "/home/user/.nix-profile/share/mime", "/run/current-system/sw/share/mime")
No file found for "application/vnd.gtkwave-lxt.xml" , even though the file appeared in a directory listing.
Either it was just removed, or the directory doesn't have executable permission...
("/home/user/.local/share/mime", "/nix/store/mm0q2dsggqirsmcvyrjzwk3fyw8w3syi-kcoreaddons-5.81.0-bin/share/mime", "/home/user/.nix-profile/share/mime", "/run/current-system/sw/share/mime")
No file found for "application/vnd.gtkwave-lxt2.xml" , even though the file appeared in a directory listing.
Either it was just removed, or the directory doesn't have executable permission...
("/home/user/.local/share/mime", "/nix/store/mm0q2dsggqirsmcvyrjzwk3fyw8w3syi-kcoreaddons-5.81.0-bin/share/mime", "/home/user/.nix-profile/share/mime", "/run/current-system/sw/share/mime")
No file found for "application/vnd.gtkwave-vcd.xml" , even though the file appeared in a directory listing.
Either it was just removed, or the directory doesn't have executable permission...
("/home/user/.local/share/mime", "/nix/store/mm0q2dsggqirsmcvyrjzwk3fyw8w3syi-kcoreaddons-5.81.0-bin/share/mime", "/home/user/.nix-profile/share/mime", "/run/current-system/sw/share/mime")
No file found for "application/vnd.gtkwave-vzt.xml" , even though the file appeared in a directory listing.
Either it was just removed, or the directory doesn't have executable permission...
("/home/user/.local/share/mime", "/nix/store/mm0q2dsggqirsmcvyrjzwk3fyw8w3syi-kcoreaddons-5.81.0-bin/share/mime", "/home/user/.nix-profile/share/mime", "/run/current-system/sw/share/mime")
No file found for "application/vnd.nextcloud.xml" , even though the file appeared in a directory listing.
Either it was just removed, or the directory doesn't have executable permission...
("/home/user/.local/share/mime", "/nix/store/mm0q2dsggqirsmcvyrjzwk3fyw8w3syi-kcoreaddons-5.81.0-bin/share/mime", "/home/user/.nix-profile/share/mime", "/run/current-system/sw/share/mime")
"application/vnd.gtkwave-lxt" hasDefinitionFile: false
```

How my mime files in .nix-profile look like (they all decided to go into a `packages` folder...):
```
tree .nix-profile/share/mime/
.nix-profile/share/mime/
└── packages
    ├── nextcloud.xml -> /nix/store/z77mqqnm0mdapff3gydpgzrh2bc42ifc-nextcloud-client-3.3.5/share/mime/packages/nextcloud.xml
    ├── x-gtkwave-extension-ae2.xml -> /nix/store/7n6f477gby0rgzcky9ix129hg576x5af-gtkwave-3.3.109/share/mime/packages/x-gtkwave-extension-ae2.xml
    ├── x-gtkwave-extension-aet.xml -> /nix/store/7n6f477gby0rgzcky9ix129hg576x5af-gtkwave-3.3.109/share/mime/packages/x-gtkwave-extension-aet.xml
    ├── x-gtkwave-extension-evcd.xml -> /nix/store/7n6f477gby0rgzcky9ix129hg576x5af-gtkwave-3.3.109/share/mime/packages/x-gtkwave-extension-evcd.xml
    ├── x-gtkwave-extension-fst.xml -> /nix/store/7n6f477gby0rgzcky9ix129hg576x5af-gtkwave-3.3.109/share/mime/packages/x-gtkwave-extension-fst.xml
    ├── x-gtkwave-extension-ghw.xml -> /nix/store/7n6f477gby0rgzcky9ix129hg576x5af-gtkwave-3.3.109/share/mime/packages/x-gtkwave-extension-ghw.xml
    ├── x-gtkwave-extension-gtkw.xml -> /nix/store/7n6f477gby0rgzcky9ix129hg576x5af-gtkwave-3.3.109/share/mime/packages/x-gtkwave-extension-gtkw.xml
    ├── x-gtkwave-extension-lx2.xml -> /nix/store/7n6f477gby0rgzcky9ix129hg576x5af-gtkwave-3.3.109/share/mime/packages/x-gtkwave-extension-lx2.xml
    ├── x-gtkwave-extension-lxt2.xml -> /nix/store/7n6f477gby0rgzcky9ix129hg576x5af-gtkwave-3.3.109/share/mime/packages/x-gtkwave-extension-lxt2.xml
    ├── x-gtkwave-extension-lxt.xml -> /nix/store/7n6f477gby0rgzcky9ix129hg576x5af-gtkwave-3.3.109/share/mime/packages/x-gtkwave-extension-lxt.xml
    ├── x-gtkwave-extension-vcd.xml -> /nix/store/7n6f477gby0rgzcky9ix129hg576x5af-gtkwave-3.3.109/share/mime/packages/x-gtkwave-extension-vcd.xml
    └── x-gtkwave-extension-vzt.xml -> /nix/store/7n6f477gby0rgzcky9ix129hg576x5af-gtkwave-3.3.109/share/mime/packages/x-gtkwave-extension-vzt.xml

1 directory, 12 files
```

All the application mime xmls in `/run/current-system/sw/share/mime` are inside of various folders (there is also an `application` folder):
```
tree sw/share/mime/
sw/share/mime/
├── aliases
├── application
│   ├── andrew-inset.xml
│   ├── annodex.xml
│   ├── atom+xml.xml
...
│   ├── zlib.xml
│   └── zstd.xml
├── audio
│   ├── aac.xml
│   ├── ac3.xml
│   ├── amr-wb.xml
...
│   ├── x-xi.xml
│   ├── x-xmf.xml
│   └── x-xm.xml
├── font
│   ├── collection.xml
│   ├── otf.xml
│   ├── ttf.xml
│   ├── woff2.xml
│   └── woff.xml
├── generic-icons
├── globs
├── globs2
├── icons
├── image
│   ├── bmp.xml
│   ├── cgm.xml
...
│   └── x-xwindowdump.xml
├── inode
│   ├── blockdevice.xml
│   ├── chardevice.xml
...
│   └── vnd.kde.service.xmpp-server.xml
├── magic
├── message
│   ├── delivery-status.xml
│   ├── disposition-notification.xml
│   ├── external-body.xml
│   ├── news.xml
│   ├── partial.xml
│   ├── rfc822.xml
│   └── x-gnu-rmail.xml
├── mime.cache
├── model
│   ├── iges.xml
│   ├── stl.xml
│   └── vrml.xml
├── multipart
│   ├── alternative.xml
│   ├── appledouble.xml
...
│   ├── signed.xml
│   └── x-mixed-replace.xml
├── packages
│   ├── freedesktop.org.xml -> /nix/store/jnz15vf7y1aq8x14gblzwwhm94jqadj6-shared-mime-info-1.13.1/share/mime/packages/freedesktop.org.xml
...
│   └── kf5_network.xml -> /nix/store/7p7w7ib5x6ispd6kb6yvwm61blgq1pbs-kio-extras-21.04.0/share/mime/packages/kf5_network.xml
├── subclasses
├── text
│   ├── cache-manifest.xml
│   ├── calendar.xml
...
│   └── x-theora+ogg.xml
├── x-content
│   ├── audio-cdda.xml
...
│   └── win32-software.xml
├── x-epoc
│   └── x-sisx-app.xml
└── XMLnamespaces

13 directories, 956 files
```
