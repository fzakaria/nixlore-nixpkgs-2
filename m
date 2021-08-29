From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Deluge should be split into separate CLI and GUI versions
Date: Sun, 29 Aug 2021 00:21:27 +0000
Message-ID: <136069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136069
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Currently, deluge pulls in GTK3 even if it is running headlessly making the closure far bigger than it needs to be.

Other distributions (Debian as an example) split out deluged, deluge-cli and deluge-gui into separate packages.

*Additionally*, not only do we pull in GTK3, but we also pull in all its -dev dependencies, which is definitely not correct.

Not going to have time to look at this ATM.
```
$ nix-store --query -R /nix/store/05x8sj6d81v61mfv7v3mpjzi7i5yh6kx-python3.9-deluge-2.0.3 | grep dev
/nix/store/5hv37pqwjzsd45pj7va82w97dmvv6pbs-zlib-1.2.11-dev
/nix/store/2x091d99vf1kjmc2xi47nb1qvqxj59jc-libpng-apng-1.6.37-dev
/nix/store/hdag9ajgkbacsxmb6xwdn7a8ifya8s5r-python3.9-cffi-1.14.5-dev
/nix/store/f57zkv160ac549k8dhw02ch4jb7spk5r-python3.9-cryptography-3.4.7-dev
/nix/store/5aqdrkcqf64lsxlrgmnxpf167a0yzmr1-python3.9-pyopenssl-20.0.1-dev
/nix/store/pfcx16c0ggbaz9j0ql03yjdz31lssx4m-libxcb-1.14-dev
/nix/store/3sf7zccnilvcqb6vpb61g5avpilvrk1s-xcb-util-0.4.0-dev
/nix/store/iwd8ic5hhwdxn5dga0im55g5hjl270cd-glibc-2.33-47-dev
/nix/store/sws2v5j145i6qbvd5vzka8d7isyi55l3-libffi-3.4.2-dev
/nix/store/a1h6ss6zx0q543sbb0wjain75mfzp4qa-glib-2.68.3-dev
/nix/store/2mcspni88cq0fn6k5k468cbhpx3akdk4-bzip2-1.0.6.0.2-dev
/nix/store/i3jmkg9hwb9ss6c8mwlwxvqpldl2px6q-freetype-2.11.0-dev
/nix/store/i6sbpknwf4b37q3b507sj5jk6xi37ydj-fontconfig-2.13.94-dev
/nix/store/psldkb7gm9hzkh7hvf7lyavbk6c5rfp6-expat-2.4.1-dev
/nix/store/4agx5ypl8w1wjf9rwipfyr3l9bqa3c2f-libglvnd-1.3.3-dev
/nix/store/qhy3i31xw1ydgy23ymbv69ap3l1yxghx-libGL-1.3.3-dev
/nix/store/g4da5syjj69p11npzf9bcj3s429snk3r-libXau-1.0.9-dev
/nix/store/v5g2bns4pszfx8gxdwxzarf22v946w85-libXext-1.3.4-dev
/nix/store/zbibvxjirly4gcykl6l4d08arajz8mk6-libX11-1.7.2-dev
/nix/store/x0k5w4xz0gqjnlffi1xwmxhscyz0d4p5-libXrender-0.9.10-dev
/nix/store/i3x4h3hbs4vdj29nkng0fij5gzipl09c-cairo-1.16.0-dev
/nix/store/79ih68gpmh4s54k2jfnmg99i1qjk49dg-python3.9-pygobject-3.40.1-dev
/nix/store/fyc1d0lgsbna1r24mjkqwj4srhl4s6py-libtorrent-rasterbar-1.2.11-dev
/nix/store/7fy5dr5lx22wn1n5l1pvsacrli87hd7q-xz-5.2.5-dev
/nix/store/dmg49fmv4ims56l415g6nwfcx1vpy9xa-libjpeg-turbo-2.1.0-dev
/nix/store/1r4c5p3bamjaqmicsrp4vqcqh6hqwmvb-libtiff-4.3.0-dev
/nix/store/mvm65g91p9r4aa1fyqjb1ra30lb28sxk-gdk-pixbuf-2.42.6-dev
/nix/store/iqyyy7cw98bjq2ya5p335i15v9acynxa-librsvg-2.50.7-dev
/nix/store/21xr43sx8cszvlja0dwaqgqwfza7bf1b-wayland-1.19.0-dev
/nix/store/63ywnx6bcj9lxxfsfwn7zvzpw0ldswxh-atk-2.36.0-dev
/nix/store/gzldmfvy21bpg6b0cnilmkk1slb2pdaa-libICE-1.0.10-dev
/nix/store/8bz7xbxm9w3k3vmaljwwg8zzanhrywvk-libSM-1.2.3-dev
/nix/store/l4fm2lyi8nkamzzfr2aamrmcah3rfa7c-libXfixes-6.0.0-dev
/nix/store/cqhgbihbj0bxmznn5mb6va2ksryr7nyk-libXcomposite-0.4.5-dev
/nix/store/dc1rq4y9i2mx2ngznfl2hxbjlyrx4bya-libXinerama-1.1.4-dev
/nix/store/dzlw8n4npp38xy8v17239lnr6zd9764i-libXcursor-1.2.0-dev
/nix/store/lfldhb8a5mrawhzdsk8xnnh4sm95ns6a-libXft-2.3.3-dev
/nix/store/nm95iah26pyzbqi6vii56zaavggnmmd2-harfbuzz-2.8.2-dev
/nix/store/l62zd61cpb4byhl6y098mwybbww4lkmd-pango-1.48.5-dev
/nix/store/dkhw4yj6nv6l8p98kqc8am6qpgyv13cv-gmp-6.2.1-dev
/nix/store/pg2d5r2klsc7d90yvm62rh7z279bkqhq-cups-2.3.3-dev
/nix/store/sad7krnz20gi4mjlgw1bsz6cm6qy2iv9-libXrandr-1.5.2-dev
/nix/store/w4d399a32mvgr4i6c2flfpid6dzjqx34-libXi-1.7.10-dev
/nix/store/lfw77g8nh4y7l9cb1l92z1wyhv56bsc3-gtk+3-3.24.30-dev
/nix/store/xfcnaickn31bn93y8xv3i77b3vn63chn-python3.9-dbus-python-1.2.16-dev
/nix/store/xwbvnk18s857b8zpf0iklqbq46gv8lmq-gobject-introspection-1.68.0-dev
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. install deluge
2. observe the large closure

### Notify maintainers

Cc: @petabyteboy

---
GitHub: https://github.com/NixOS/nixpkgs/issues/136069
