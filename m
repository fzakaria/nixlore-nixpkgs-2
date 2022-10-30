From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_thunderbird=E2=80=99s_desktop_file_only_supports_web_browse?= =?utf-8?q?r_MIME_types?=
Date: Sun, 30 Oct 2022 05:37:57 +0000
Message-ID: <194851.c1296119439@nixpkgs.nixlore.dev>
In-Reply-To: <194851@nixpkgs.nixlore.dev>
References: <194851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194851#issuecomment-1296119439
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My proposal desktop entry:

```
[Desktop Entry]
Type=Application
# Version=1.5
Version=1.4
Name=Thunderbird
GenericName=Email Client
Comment=Read and write e-mails or RSS feeds, or manage tasks on calendars.
Icon=thunderbird
Exec=thunderbird %U
Terminal=false
Actions=profile-manager-window;safe-mode
MimeType=message/rfc822;x-scheme-handler/mailto;text/calendar;text/x-vcard;
Categories=Network;Calendar;Chat;ContactManagement;Email;Feed;GTK;News
Keywords=mail;email;e-mail;messages;rss;calendar;address book;addressbook;chat
StartupNotify=true
# SingleMainWindow=true

[Desktop Action profile-manager-window]
Exec=thunderbird --ProfileManger
Name=Profile Manager

[Desktop Action safe-mode]
Exec=thunderbird --safe-mode
Name=Safe Mode
```

We cannot use `SingleMainWindow` since `Version` is hardcoded to `1.4` in `makeDesktopItem`.

References:

Desktop Entry Specification:
https://specifications.freedesktop.org/desktop-entry-spec/desktop-entry-spec-latest.html

Desktop Menu Specification:
https://specifications.freedesktop.org/menu-spec/latest/

Current wrong desktop entry:

```
[Desktop Entry]
Actions=new-private-window;new-window;profile-manager-window
Categories=Network;WebBrowser
Exec=thunderbird %U
GenericName=Web Browser
Icon=thunderbird
MimeType=text/html;text/xml;application/xhtml+xml;application/vnd.mozilla.xul+xml;x-scheme-handler/http;x-scheme-handler/https;x-scheme-handler/ftp
Name=Thunderbird
Type=Application
Version=1.4

[Desktop Action new-private-window]
Exec=thunderbird --private-window %U
Name=New Private Window

[Desktop Action new-window]
Exec=thunderbird --new-window %U
Name=New Window

[Desktop Action profile-manager-window]
Exec=thunderbird --ProfileManger
Name=Profile Manager
```


Template used for Gentoo:
https://gitweb.gentoo.org/repo/gentoo.git/tree/mail-client/thunderbird/files/icon/thunderbird-r2.desktop

```
[Desktop Entry]
Version=1.0
Name=@NAME@
GenericName=Email
Comment=Send and Receive Email
Comment[ca]=Llegiu i escriviu correu
Comment[cs]=Čtení a psaní pošty
Comment[de]=Emails lesen und verfassen
Comment[fi]=Lue ja kirjoita sähköposteja
Comment[fr]=Lire et écrire des courriels
Comment[it]=Leggere e scrivere email
Comment[ja]=メールの読み書き
Comment[pl]=Czytanie i wysyłanie e-maili
Comment[pt_BR]=Ler e escrever suas mensagens
Comment[sv]=Läs och skriv e-post
Exec=@EXEC@ %u
Icon=@ICON@
Terminal=false
Type=Application
MimeType=message/rfc822;text/calendar;x-scheme-handler/mailto;
StartupNotify=true
Categories=Network;Email;Calendar;
Keywords=email;messages;calendar
Actions=profile-manager-window;

[Desktop Action profile-manager-window]
Name=Open the Profile Manager
Name[de]=Profilverwaltung öffnen
Name[cs]=Správa profilů
Exec=@EXEC@ --ProfileManager
```

Debian:
http://deb.debian.org/debian/pool/main/t/thunderbird/thunderbird_91.13.0-1~deb11u1.debian.tar.xz

```
[Desktop Entry]
Name=Thunderbird
Comment=Read/Write Mail/News with Thunderbird
GenericName=Mail Client
Exec=/usr/bin/thunderbird %u
Terminal=false
X-MultipleArgs=false
Type=Application
Version=1.0
Icon=thunderbird
Categories=Network;Email;News;GTK;
MimeType=message/rfc822;x-scheme-handler/mailto;text/calendar;text/x-vcard;
StartupWMClass=thunderbird
StartupNotify=true
Name[ast]=Veceru de corréu Thunderbird
(snip)
Name[zh_TW]=Thunderbird 郵件
Comment[ast]=Lleer y escribir corréu electrónicu
(snip)
Comment[zh_TW]=以 Mozilla Thunderbird 讀寫郵件或新聞
GenericName[ast]=Client de correu
(snip)
GenericName[zh_TW]=郵件用戶端
Keywords=EMail;E-mail;Contact;Addressbook;News;
Keywords[ast]=Corréu;Corréu-e;Noticies;Discusiones;Mensaxes;Canales;RSS
(snip)
Keywords[zh_CN]=Mail;E-Mail;Email;Newsgroup;Feed;RSS;电子;邮件;新闻;Thunderbird;tb;雷鸟;电邮;邮箱;阅读器;
```
