From: "aergonaut" <aergonaut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yabai: 3.3.4 -> 3.3.6
Date: Tue, 04 May 2021 16:47:37 +0000
Message-ID: <108861.c832087889@nixpkgs.nixlore.dev>
In-Reply-To: <108861@nixpkgs.nixlore.dev>
References: <108861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108861#issuecomment-832087889
X-GitHub-Login: aergonaut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone finding this issue and wanting to install the latest Yabai (3.3.8 as of this comment) from the GitHub binaries, I had to change the overlay @cmacrae posted to the following:

```nix
self: super: {
  yabai = super.yabai.overrideAttrs (
    o: rec {
      version = "3.3.8";
      src = builtins.fetchTarball {
        url = "https://github.com/koekeishiya/yabai/releases/download/v${version}/yabai-v${version}.tar.gz";
        sha256 = "1qh1vf52j0b3lyrm005c8c98s39rk1lq61rrq0ml2yr4h77rq3xv";
      };

      installPhase = ''
        mkdir -p $out/bin
        mkdir -p $out/share/man/man1/
        cp ./bin/yabai $out/bin/yabai
        cp ./doc/yabai.1 $out/share/man/man1/yabai.1
      '';
    }
  );
}
```

My Nix version

```
$ nix --version
nix (Nix) 2.4pre20210326_dd77f71
```

Apparently no longer unpacks tarballs into an `archive` directory, but just puts the contents directly in the working directory.
