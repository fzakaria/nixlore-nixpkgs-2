From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `SDL_mixer` runtime closure pulls in `-dev` packages into games closures
Date: Sun, 18 Sep 2022 10:29:04 +0000
Message-ID: <191770.c1250238925@nixpkgs.nixlore.dev>
In-Reply-To: <191770@nixpkgs.nixlore.dev>
References: <191770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191770#issuecomment-1250238925
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `smpeg2` retains `SDL2-dev`: https://github.com/NixOS/nixpkgs/pull/191778

```
$ nix-store --query --graph $(nix-build -A fheroes2) |& fgrep SDL2 |& fgrep dev
"00s60mih2p1j2pq5cavk5z57ps35p9ji-SDL2-2.0.22-dev" -> "3yqs2i9j7piczkdvh1iaqh0825nvqsl0-SDL2_mixer-2.0.4" [color = "burlywood"];
"5h826n6h2yf1q1grvvqs3i0756qpml8z-libvorbis-1.3.7-dev" -> "3yqs2i9j7piczkdvh1iaqh0825nvqsl0-SDL2_mixer-2.0.4" [color = "red"];
"9ldsbybb2cws4a7bn143i766vv87651b-flac-1.3.4-dev" -> "3yqs2i9j7piczkdvh1iaqh0825nvqsl0-SDL2_mixer-2.0.4" [color = "magenta"];
"vndf0baj61y5s07whxyyljr9zz41f1l2-libogg-1.3.5-dev" -> "3yqs2i9j7piczkdvh1iaqh0825nvqsl0-SDL2_mixer-2.0.4" [color = "black"];
"00s60mih2p1j2pq5cavk5z57ps35p9ji-SDL2-2.0.22-dev" [label = "SDL2-2.0.22-dev", shape = box, style = filled, fillcolor = "#ff0000"];
"h7fa27y475m4ww7fz9qvpzx33wa7jc1v-libX11-1.8.1-dev" -> "00s60mih2p1j2pq5cavk5z57ps35p9ji-SDL2-2.0.22-dev" [color = "red"];
"hn7d9lbaqm440al2gsljq4k21xqr21jx-libGL-1.5.0-dev" -> "00s60mih2p1j2pq5cavk5z57ps35p9ji-SDL2-2.0.22-dev" [color = "green"];
"jr0xb35lkzz07qigczbdzq1kpflhq18y-SDL2-2.0.22" -> "00s60mih2p1j2pq5cavk5z57ps35p9ji-SDL2-2.0.22-dev" [color = "blue"];
"kx0prfpdazc122yp090dndsgfhv376jw-bash-5.1-p16" -> "00s60mih2p1j2pq5cavk5z57ps35p9ji-SDL2-2.0.22-dev" [color = "magenta"];
"n4lkr36d9fdbk4mkz211lkb4bbr8rzds-xorgproto-2021.5" -> "00s60mih2p1j2pq5cavk5z57ps35p9ji-SDL2-2.0.22-dev" [color = "burlywood"];
"00s60mih2p1j2pq5cavk5z57ps35p9ji-SDL2-2.0.22-dev" -> "904i3l3faqkhlxd5181bnh1w0lm35ykf-smpeg2-unstable-2022-05-26" [color = "burlywood"];
```
