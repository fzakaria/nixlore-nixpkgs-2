From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ardour: 6.9 -> 7.1
Date: Sun, 06 Nov 2022 14:39:55 +0000
Message-ID: <196290.c1304816352@nixpkgs.nixlore.dev>
In-Reply-To: <196290@nixpkgs.nixlore.dev>
References: <196290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196290#issuecomment-1304816352
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@anoadragon453 That doesn't build for me, I get:
```
Automatic merge went well; stopped before committing as requested
$ nix-env --option system x86_64-linux -f /home/bart/.cache/nixpkgs-review/pr-196290-5/nixpkgs -qaP --xml --out-path --show-trace --meta
1 package added:
ardour_6 (init at 6.9)

1 package updated:
ardour (6.9 → 7.1)

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/bart/.cache/nixpkgs-review/pr-196290-5/build.nix
error: build of '/nix/store/f96dn18w8scqs3imsk5ccb27201cf9k6-ardour-7.1.drv' on 'ssh://nixBuild@builder' failed: builder for '/nix/store/f96dn18w8scqs3imsk5ccb27201cf9k6-ardour-7.1.drv' failed with exit code 1;
       last 10 log lines:
       > removed '/nix/store/wmcsp68ckzidh5b1sxfx17bcpx9ss6qp-ardour-7.1/share/icons/hicolor/256x256/apps/ardour7.png'
       > 'gtk2_ardour/resources/Ardour-icon_256px.png' -> '/nix/store/wmcsp68ckzidh5b1sxfx17bcpx9ss6qp-ardour-7.1/share/icons/hicolor/256x256/apps/ardour7.png'
       > removed '/nix/store/wmcsp68ckzidh5b1sxfx17bcpx9ss6qp-ardour-7.1/share/icons/hicolor/512x512/apps/ardour7.png'
       > 'gtk2_ardour/resources/Ardour-icon_512px.png' -> '/nix/store/wmcsp68ckzidh5b1sxfx17bcpx9ss6qp-ardour-7.1/share/icons/hicolor/512x512/apps/ardour7.png'
       > install: creating directory '/nix/store/wmcsp68ckzidh5b1sxfx17bcpx9ss6qp-ardour-7.1/share/man'
       > install: creating directory '/nix/store/wmcsp68ckzidh5b1sxfx17bcpx9ss6qp-ardour-7.1/share/man/man1'
       > 'ardour.1' -> '/nix/store/wmcsp68ckzidh5b1sxfx17bcpx9ss6qp-ardour-7.1/share/man/man1/ardour.1'
       > 'MIDI Beats'  'MIDI Chords'  'MIDI Progressions'
       > install: creating directory '/nix/store/wmcsp68ckzidh5b1sxfx17bcpx9ss6qp-ardour-7.1/share/media'
       > install: omitting directory '/nix/store/vzmx96hjs7k1czfb0c8akpfzj8wbxac6-source'
       For full logs, run 'nix log /nix/store/f96dn18w8scqs3imsk5ccb27201cf9k6-ardour-7.1.drv'.
```
