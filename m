From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racket: Update source hashes
Date: Fri, 27 Nov 2020 15:13:38 +0000
Message-ID: <105147.c734880122@nixpkgs.nixlore.dev>
In-Reply-To: <105147@nixpkgs.nixlore.dev>
References: <105147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105147#issuecomment-734880122
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~offtopic question: Is there a way to provide libportaudio.so and ffmpeg to the video racket package without recompiling racket or something like that?~~
Edit: this hack worked:
```
portaudio=$(nix build --json nixpkgs#portaudio | jq -r '.[0].outputs.out')/lib
ffmpeg=$(nix build --json nixpkgs#ffmpeg-full | jq -r '.[0].outputs.out')/lib

LD_LIBRARY_PATH=$portaudio:$ffmpeg drracket
```
