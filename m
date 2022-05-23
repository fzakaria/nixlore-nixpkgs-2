From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] box64: init at 0.1.8
Date: Mon, 23 May 2022 08:10:53 +0000
Message-ID: <173987.c1134330893@nixpkgs.nixlore.dev>
In-Reply-To: <173987@nixpkgs.nixlore.dev>
References: <173987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173987#issuecomment-1134330893
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`vectoroids` seems like an easy test.

```sh
# Build Box64
nix-build . -A box64
mv result box64

# Fetch target game
nix-build . --argstr system "x86_64-linux" -A vectoroids
mv result vectoroids

# Fetch & expose native libraries for game
for lib in SDL SDL_image SDL_mixer; do
  export LD_LIBRARY_PATH="${LD_LIBRARY_PATH-}${LD_LIBRARY_PATH:+:}$(nix-build . --no-out-link -A $lib)/lib"
done

# Run
./box64/bin/box64 ./vectoroids/bin/vectoroids
```

![IMG_20220523_100915](https://user-images.githubusercontent.com/23431373/169773819-841e990e-ecd8-41ed-bbeb-4490e726ff85.jpg)
