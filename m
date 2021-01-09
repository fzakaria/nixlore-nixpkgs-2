From: "cmacrae" <cmacrae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yabai: 3.3.4 -> 3.3.6
Date: Sat, 09 Jan 2021 17:06:27 +0000
Message-ID: <108861.c757336198@nixpkgs.nixlore.dev>
In-Reply-To: <108861@nixpkgs.nixlore.dev>
References: <108861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108861#issuecomment-757336198
X-GitHub-Login: cmacrae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haha, it's all good! At least you know now 👍   
That's very kind of you, but not to worry, I'm a heavy user of yabai and only manage my systems with Nix. So, rest assured I'll get around to it soon :)

In the time being, you can use [an overlay](https://nixos.org/nixpkgs/manual/#chap-overlays) that simply grabs the latest binary from the yabai releases:
```nix
self: super: {
  yabai = super.yabai.overrideAttrs (o: rec {
    version = "3.3.6";
    src = builtins.fetchTarball {
      url = "https://github.com/koekeishiya/yabai/releases/download/v${version}/yabai-v${version}.tar.gz";
      sha256 = "00iblhdx89wyvasl3hm95w91z4mrwb7pbfdvg9cmpcnqphbfs5ld";
    };

    installPhase = ''
      mkdir -p $out/bin
      mkdir -p $out/share/man/man1/
      cp ./archive/bin/yabai $out/bin/yabai
      cp ./archive/doc/yabai.1 $out/share/man/man1/yabai.1
    '';
  });
}
```
