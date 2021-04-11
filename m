From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Musescore opens .zip instead of Ark
Date: Sun, 11 Apr 2021 12:50:55 +0000
Message-ID: <118916.c817302913@nixpkgs.nixlore.dev>
In-Reply-To: <118916@nixpkgs.nixlore.dev>
References: <118916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118916#issuecomment-817302913
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hum, strange... I get:
```
$ file -Lb --mime-type myfile.zip
application/zip
```
(the file is just produced with the `zip` command line)

I tried to check the .desktop file, I can see :
```
$ ll $(which musescore)
lrwxrwxrwx 1 root root 71 janv.  1  1970 /run/current-system/sw/bin/musescore -> /nix/store/zy314bxnjg8hbb3jnj4c46l66ym9zgp5-musescore-3.6/bin/musescore

$ cat /nix/store/zy314bxnjg8hbb3jnj4c46l66ym9zgp5-musescore-3.6/share/applications/mscore.desktop 
[Desktop Entry]
Version=1.0
Name=MuseScore 3.6
GenericName=Music notation
GenericName[de]=Notensatz
GenericName[fr]=Notation musicale
Comment=Create, play and print sheet music
Comment[ru]=Визуальный редактор нотных партитур
Comment[fr]=Gravure de partitions musicales
Exec=mscore %F
Icon=mscore
StartupNotify=true
StartupWMClass=mscore
Terminal=false
Type=Application
Categories=Qt;Audio;Sequencer;Midi;AudioVideoEditing;Music;AudioVideo;
Keywords=music;notation;composition;composing;arranging;making;sheet music;music notation software;lead sheet;leadsheet;score;full score;scorewriter;MIDI;musicxml;playback;instrument;
Keywords[de]=Musik;Noten;Musiknoten;Komposition;Komponieren;Arrangieren;Notenblatt;Notenblätter;Notationsprogramm;Musiknotationsprogramm;Musiknotation;Tabulatur;MIDI;musicxml;Instrument;
MimeType=application/x-musescore;application/x-musescore+xml;application/vnd.recordare.musicxml;application/vnd.recordare.musicxml+xml;audio/midi;application/x-bww;application/x-biab;application/x-capella;audio/x-gtp;application/x-musedata;application/x-overture;audio/x-ptb;application/x-sf2;application/x-sf3;
```

Also, I'm not sure what happens: if I use `xdg-open myfile.zip`, it opens with Ark. The problem is rather when I open it with Dolphin. Also, I just tried to right click/open with/other application, select Ark, and select "Memorize the association between the software and application/zip"... and now it opens with Ark, but Musescore is still in the "Open with" list. Don't know why Dolphin tries Musescore by default...
