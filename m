From: "merura" <merura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdesktop: 4.6.2 -> 4.6.3
Date: Sun, 19 Feb 2023 13:55:17 +0000
Message-ID: <216598.c1435995690@nixpkgs.nixlore.dev>
In-Reply-To: <216598@nixpkgs.nixlore.dev>
References: <216598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216598#issuecomment-1435995690
X-GitHub-Login: merura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Telegram not working since 4.6.2 version. I use nixos-stable and +unstable packages with flakes.
```commandline
$ telegram-desktop -workdir ~/tmp
/run/current-system/sw/bin/telegram-desktop: /nix/store/b13h86pg7lbf6vpc1vwzw6akmakyw1bs-gcc-11.3.0-lib/lib/libstdc++.so.6: version `GLIBCXX_3.4.30' not found (required by /run/current-system/sw/bin/telegram-desktop)
/run/current-system/sw/bin/telegram-desktop: /nix/store/b13h86pg7lbf6vpc1vwzw6akmakyw1bs-gcc-11.3.0-lib/lib/libstdc++.so.6: version `GLIBCXX_3.4.30' not found (required by /nix/store/wajjav2jabaaq0laky9bdkmnhxi259wr-openal-soft-1.22.2/lib/libopenal.so.1)
/run/current-system/sw/bin/telegram-desktop: /nix/store/b13h86pg7lbf6vpc1vwzw6akmakyw1bs-gcc-11.3.0-lib/lib/libstdc++.so.6: version `GLIBCXX_3.4.30' not found (required by /nix/store/b541v954rvqb8ab74j1vzxhv456p7k9l-qtbase-6.4.2/lib/libQt6Core.so.6)
/run/current-system/sw/bin/telegram-desktop: /nix/store/b13h86pg7lbf6vpc1vwzw6akmakyw1bs-gcc-11.3.0-lib/lib/libstdc++.so.6: version `GLIBCXX_3.4.30' not found (required by /nix/store/jlx2nfpi73sjb0f3096cly5ik8arw9k9-icu4c-72.1/lib/libicuuc.so.72)
$ steam-run telegram-desktop -workdir ~/tmp
/run/current-system/sw/bin/telegram-desktop: /lib64/libstdc++.so.6: version `GLIBCXX_3.4.30' not found (required by /run/current-system/sw/bin/telegram-desktop)
/run/current-system/sw/bin/telegram-desktop: /lib64/libstdc++.so.6: version `GLIBCXX_3.4.30' not found (required by /nix/store/b541v954rvqb8ab74j1vzxhv456p7k9l-qtbase-6.4.2/lib/libQt6Core.so.6)
```
But, looks like libs are OK
```commandline
$ strings /nix/store/b541v954rvqb8ab74j1vzxhv456p7k9l-qtbase-6.4.2/lib/libQt6Core.so.6 | grep GLIBCXX_3.4.30
GLIBCXX_3.4.30
_ZNSt18condition_variable4waitERSt11unique_lockISt5mutexE@GLIBCXX_3.4.30
$ strings /nix/store/jlx2nfpi73sjb0f3096cly5ik8arw9k9-icu4c-72.1/lib/libicuuc.so.72 | grep GLIBCXX_3.4.30
GLIBCXX_3.4.30
_ZNSt18condition_variable4waitERSt11unique_lockISt5mutexE@GLIBCXX_3.4.30
```
