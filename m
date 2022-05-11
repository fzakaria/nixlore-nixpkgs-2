From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis, qgis-ltr: fix dependencies on darwin
Date: Wed, 11 May 2022 19:00:41 +0000
Message-ID: <157862.c1124183131@nixpkgs.nixlore.dev>
In-Reply-To: <157862@nixpkgs.nixlore.dev>
References: <157862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157862#issuecomment-1124183131
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel as I continue working on this, it appears that the qt wrapper is what's being overly zealous, and it's going ahead and trying to wrap not just the executable but the various .dylibs and everything else inside `$out/QGIS.app/` on darwin:

```
...
installPhase completed in 1 minutes 1 seconds
qtOwnPathsHook
post-installation fixup
wrapping Qt applications in /nix/store/cfcbgz2gmnzq5q6rjc8k9pbkj27lyqyd-qgis-unwrapped-3.24.2/bin /nix/store/cfcbgz2gmnzq5q6rjc8k9pbkj27lyqyd-qgis-unwrapped-3.24.2/sbin /nix/store/cfcbgz2gmnzq5q6rjc8k9pbkj27lyqyd-qgis-unwrapped-3.24.2/libexec /nix/store/cfcbgz2gmnzq5q6rjc8k9pbkj27lyqyd-qgis-unwrapped-3.24.2/Applications /nix/store/cfcbgz2gmnzq5q6rjc8k9pbkj27lyqyd-qgis-unwrapped-3.24.2/QGIS.app
/nix/store/5fx589p0pvmdqlrnrxzkis1j8zmzibd9-stdenv-darwin/setup: line 215: read: read error: 10: Is a directory
/nix/store/5fx589p0pvmdqlrnrxzkis1j8zmzibd9-stdenv-darwin/setup: line 226: read: read error: 10: Is a directory
wrapping /nix/store/cfcbgz2gmnzq5q6rjc8k9pbkj27lyqyd-qgis-unwrapped-3.24.2/QGIS.app/Contents/MacOS/bin/qgis_bench.app/Contents/MacOS/qgis_bench
/nix/store/5fx589p0pvmdqlrnrxzkis1j8zmzibd9-stdenv-darwin/setup: line 215: read: read error: 10: Is a directory
/nix/store/5fx589p0pvmdqlrnrxzkis1j8zmzibd9-stdenv-darwin/setup: line 226: read: read error: 10: Is a directory
/nix/store/5fx589p0pvmdqlrnrxzkis1j8zmzibd9-stdenv-darwin/setup: line 215: read: read error: 10: Is a directory
/nix/store/5fx589p0pvmdqlrnrxzkis1j8zmzibd9-stdenv-darwin/setup: line 226: read: read error: 10: Is a directory
/nix/store/5fx589p0pvmdqlrnrxzkis1j8zmzibd9-stdenv-darwin/setup: line 215: read: read error: 10: Is a directory
/nix/store/5fx589p0pvmdqlrnrxzkis1j8zmzibd9-stdenv-darwin/setup: line 226: read: read error: 10: Is a directory
wrapping /nix/store/cfcbgz2gmnzq5q6rjc8k9pbkj27lyqyd-qgis-unwrapped-3.24.2/QGIS.app/Contents/MacOS/bin/qgis_process.app/Contents/MacOS/qgis_process
wrapping /nix/store/cfcbgz2gmnzq5q6rjc8k9pbkj27lyqyd-qgis-unwrapped-3.24.2/QGIS.app/Contents/MacOS/QGIS
wrapping /nix/store/cfcbgz2gmnzq5q6rjc8k9pbkj27lyqyd-qgis-unwrapped-3.24.2/QGIS.app/Contents/MacOS/lib/libqgis_app.3.24.2.dylib
wrapping /nix/store/cfcbgz2gmnzq5q6rjc8k9pbkj27lyqyd-qgis-unwrapped-3.24.2/QGIS.app/Contents/MacOS/lib/qgis/grass/bin/qgis.g.browser8
wrapping /nix/store/cfcbgz2gmnzq5q6rjc8k9pbkj27lyqyd-qgis-unwrapped-3.24.2/QGIS.app/Contents/MacOS/lib/qgis/grass/modules/qgis.d.rast8
wrapping /nix/store/cfcbgz2gmnzq5q6rjc8k9pbkj27lyqyd-qgis-unwrapped-3.24.2/QGIS.app/Contents/MacOS/lib/qgis/grass/modules/qgis.v.in8
wrapping /nix/store/cfcbgz2gmnzq5q6rjc8k9pbkj27lyqyd-qgis-unwrapped-3.24.2/QGIS.app/Contents/MacOS/lib/qgis/grass/modules/qgis.r.in8
wrapping /nix/store/cfcbgz2gmnzq5q6rjc8k9pbkj27lyqyd-qgis-unwrapped-3.24.2/QGIS.app/Contents/MacOS/lib/qgis/grass/modules/qgis.g.info8
wrapping /nix/store/cfcbgz2gmnzq5q6rjc8k9pbkj27lyqyd-qgis-unwrapped-3.24.2/QGIS.app/Contents/MacOS/lib/qgis/crssync
wrapping /nix/store/cfcbgz2gmnzq5q6rjc8k9pbkj27lyqyd-qgis-unwrapped-3.24.2/QGIS.app/Contents/MacOS/lib/libqgispython.3.24.2.dylib
...
```

Would you suggest that the best course of action here is to just set `dontWrapQtApps` on darwin and manually run `wrapQtApp` as needed?
