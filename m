From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tg v0.19 unable to run
Date: Fri, 22 Sep 2023 15:35:16 +0000
Message-ID: <256704.c1731626031@nixpkgs.nixlore.dev>
In-Reply-To: <256704@nixpkgs.nixlore.dev>
References: <256704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256704#issuecomment-1731626031
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is an extract from my configuration:
```nix
  nixpkgs.overlays = [
    (self: super: {
      tdlib = super.tdlib.overrideAttrs (old: {
        version = "1.8.4";
        src = super.fetchFromGitHub {
          owner = "tdlib";
          repo = "td";
          rev = "7eabd8ca60de025e45e99d4e5edd39f4ebd9467e";
          hash = "sha256-pVHaqG27KD+T+mBi7U+9dN2LzBxWZ5V2OUJK+FYEGrI=";
        };
      });
    })
  ];
  home.packages = with pkgs; [
    tg
  ];
  home.file."${config.xdg.configHome}/tg/conf.py".text = ''
    PHONE = "+123456789"
  '';
```
It works for me on darwin x86_64. See https://github.com/paul-nameless/tg/issues/284#issuecomment-1326221808
