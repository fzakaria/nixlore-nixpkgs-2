From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libplacebo: 4.157.0 -> 4.192.0
Date: Wed, 19 Jan 2022 19:56:47 +0000
Message-ID: <155694.c1016818070@nixpkgs.nixlore.dev>
In-Reply-To: <155694@nixpkgs.nixlore.dev>
References: <155694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155694#issuecomment-1016818070
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review:
```
27 packages updated:
anki ankisyncd celluloid celluloid curseradio haruna jellyfin-media-player jellyfin-mpv-shim jftui libplacebo (4.157.0 → 4.192.0) minitube mnemosyne mpc-qt mpv mpv-mpris mpv-with-scripts mpv-with-scripts plex-media-player plex-mpv-shim python3.10-mpv python3.9-hydrus python3.9-mpv qimgv somafm-cli stremio-shell sublime-music ytfzf

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/michael/.cache/nixpkgs-review/rev-270a1294a6bc3658a1415a2b54e0be5d44fd33f6/build.nix
error: builder for '/nix/store/y2jvb7a2si51602n7fphvvbgdcfwvrx3-anki-2.1.15.drv' failed with exit code 1;
       last 10 log lines:
       > tests/test_addons.py::test_missingManifest
       > tests/test_addons.py::test_ignoreExtraKeys
       > tests/test_addons.py::test_conflictsMustBeStrings
       >   /build/anki-2.1.15/tests/test_addons.py:83: DeprecationWarning: Please use assertEqual instead.
       >     assert_equals(adm.readManifestFile(zfile), expectedManifest)
       >
       > -- Docs: https://docs.pytest.org/en/stable/warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/test_collection.py::test_create_open - AssertionError
       > ================= 1 failed, 130 passed, 10 warnings in 24.28s ==================
       For full logs, run 'nix log /nix/store/y2jvb7a2si51602n7fphvvbgdcfwvrx3-anki-2.1.15.drv'.
error: 1 dependencies of derivation '/nix/store/lf0z4gg061825krmwv7bvnq66ki0lsvx-ankisyncd-2.2.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pj37rrkcj41866dhn0qaa0hhg0ckav9n-mnemosyne-2.7.2.drv' failed to build
error: 3 dependencies of derivation '/nix/store/0jlx2adqxp6s28fx2b3mxr2pah28i0vz-review-shell.drv' failed to build
3 packages failed to build:
anki ankisyncd mnemosyne

22 packages built:
celluloid curseradio haruna hydrus jellyfin-media-player jellyfin-mpv-shim jftui libplacebo minitube mpc-qt mpv mpv-unwrapped mpvScripts.mpris plex-media-player plex-mpv-shim python310Packages.mpv python39Packages.mpv qimgv somafm-cli stremio sublime-music ytfzf
```

Anki is already broken on Hydra so this isn't a regression (the other two packages depend on it).
