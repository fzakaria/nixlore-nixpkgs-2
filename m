From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `SDL_mixer` runtime closure pulls in `-dev` packages into games closures
Date: Sun, 18 Sep 2022 10:08:36 +0000
Message-ID: <191770.c1250235558@nixpkgs.nixlore.dev>
In-Reply-To: <191770@nixpkgs.nixlore.dev>
References: <191770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191770#issuecomment-1250235558
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `libopus-dev` gets leaked via `opusfile`: https://github.com/NixOS/nixpkgs/pull/191782

```
nix-store --query --graph $(nix-build -A fheroes2) |& fgrep opus
"7n3s0j5g01jnbj75k53zmj45xzgd6sq2-opusfile-0.12" -> "8k2qyyk42yryiqi4mmfb3wf4f2d4c0pc-SDL2_mixer-2.0.4" [color = "red"];
"7n3s0j5g01jnbj75k53zmj45xzgd6sq2-opusfile-0.12" [label = "opusfile-0.12", shape = box, style = filled, fillcolor = "#ff0000"];
"5nh3xmnx2lybwzl3p328q7b9rfh1ssyb-openssl-3.0.5" -> "7n3s0j5g01jnbj75k53zmj45xzgd6sq2-opusfile-0.12" [color = "burlywood"];
"bzd91shky9j9d43girrrj6vmqlw7x9m8-glibc-2.35-163" -> "7n3s0j5g01jnbj75k53zmj45xzgd6sq2-opusfile-0.12" [color = "black"];
"mdyqkqmxd2vb6cjrcyijyw4xk0077rcl-libopus-1.3.1-dev" -> "7n3s0j5g01jnbj75k53zmj45xzgd6sq2-opusfile-0.12" [color = "red"];
"p2biarr7kbpnrmz0swb9pi0cmh5y0rf9-libopus-1.3.1" -> "7n3s0j5g01jnbj75k53zmj45xzgd6sq2-opusfile-0.12" [color = "green"];
"scsqn4bx6dbs31x3khakcnl5997h1ncb-libogg-1.3.5" -> "7n3s0j5g01jnbj75k53zmj45xzgd6sq2-opusfile-0.12" [color = "blue"];
"p2biarr7kbpnrmz0swb9pi0cmh5y0rf9-libopus-1.3.1" -> "2wms6bqcvdw5xcrqasf9yw1mrnibmjsi-libsndfile-1.1.0" [color = "green"];
"mdyqkqmxd2vb6cjrcyijyw4xk0077rcl-libopus-1.3.1-dev" [label = "libopus-1.3.1-dev", shape = box, style = filled, fillcolor = "#ff0000"];
"p2biarr7kbpnrmz0swb9pi0cmh5y0rf9-libopus-1.3.1" -> "mdyqkqmxd2vb6cjrcyijyw4xk0077rcl-libopus-1.3.1-dev" [color = "magenta"];
"p2biarr7kbpnrmz0swb9pi0cmh5y0rf9-libopus-1.3.1" [label = "libopus-1.3.1", shape = box, style = filled, fillcolor = "#ff0000"];
"bzd91shky9j9d43girrrj6vmqlw7x9m8-glibc-2.35-163" -> "p2biarr7kbpnrmz0swb9pi0cmh5y0rf9-libopus-1.3.1" [color = "green"];
"p2biarr7kbpnrmz0swb9pi0cmh5y0rf9-libopus-1.3.1" -> "qw56rjzw2a6mxgp7wjiyqrrqpz0a4j75-libjack2-1.9.19" [color = "burlywood"];
"p2biarr7kbpnrmz0swb9pi0cmh5y0rf9-libopus-1.3.1" -> "2aar3zl3mmw65g75pdqm3p7qnh10jwqk-gst-plugins-base-1.20.3" [color = "green"];
"p2biarr7kbpnrmz0swb9pi0cmh5y0rf9-libopus-1.3.1" -> "lq9a2kmvwm278m9vyk48fp2a7n8hhg97-ffmpeg-4.4.2" [color = "red"];
```
