From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow use of "mac" as a pinentry flavor
Date: Sun, 02 Jul 2023 18:19:52 +0000
Message-ID: <240819.c1616760598@nixpkgs.nixlore.dev>
In-Reply-To: <240819@nixpkgs.nixlore.dev>
References: <240819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240819#issuecomment-1616760598
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, I just manually configure `gpg-agent.conf` using `home.file`:

```nix
lib.mkIf pkgs.stdenv.isDarwin {
  home.file.".gnupg/gpg-agent.conf".text = ''
    pinentry-program ${pkgs.pinentry_mac}/Applications/pinentry-mac.app/Contents/MacOS/pinentry-mac
  '';
}
```

https://github.com/midchildan/dotfiles/blob/003d2035ee2c257d363476660e286bb375cd1a21/nix/home/modules/gnupg/default.nix
