From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt6.qtbase: Could not find qmake spec 'linux-g++'
Date: Sun, 14 Aug 2022 17:36:05 +0000
Message-ID: <186599.c1214420304@nixpkgs.nixlore.dev>
In-Reply-To: <186599@nixpkgs.nixlore.dev>
References: <186599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186599#issuecomment-1214420304
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#186689 - ported most of the hooks, got PyQT6 sort of working without needing a hacky merged qtbase. Failing at the end of the build looking for libexec/moc in the wrong place, it's trying the non-dev output of qtbase.

```
 make[1]: *** No rule to make target '/nix/store/aqs2sib5wir0d3qdrivvq76zr9xm7vjm-qtbase-6.3.1/libexec/moc', needed by 'moc_qpycore_event_handlers.cpp'.  Stop.
 ```
 
update: Probably fixed, needed to add `QT_HOST_LIBEXECS` to `fix-qt-builtin-paths.sh`
