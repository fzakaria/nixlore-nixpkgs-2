From: "GeopJr" <GeopJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collision: init at 3.3.1
Date: Fri, 20 Jan 2023 22:45:04 +0000
Message-ID: <195395.c1399039520@nixpkgs.nixlore.dev>
In-Reply-To: <195395@nixpkgs.nixlore.dev>
References: <195395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195395#issuecomment-1399039520
X-GitHub-Login: GeopJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this better (as to not break existing scripts using it)? https://github.com/GeopJr/Collision/commit/f9dec3ad7047a11267b60550c0cec37b25816452

edit:
Otherwise, you might have better luck manually running the commands you need (the makefile was mostly written for users), like the AUR package and the flatpak do:

```bash
# Assuming you have installed the shards already and the binding generator has been built
./bin/gi-crystal
shards build -Dpreview_mt --release --no-debug # or "crystal build ./src/collision.cr -Dpreview_mt --release --no-debug" to skip the shard check if the environment doesn't have network access - beware, the output location will be `./collision` instead

# anything else that you need to compile & install (translations, .desktop files, metainfo)
```
