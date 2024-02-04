From: "Prn-Ice" <Prn-Ice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apps launched by xdg-open can misbehave when called from FHS envs or wrapped programs
Date: Sun, 04 Feb 2024 11:57:39 +0000
Message-ID: <160923.c1925722747@nixpkgs.nixlore.dev>
In-Reply-To: <160923@nixpkgs.nixlore.dev>
References: <160923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160923#issuecomment-1925722747
X-GitHub-Login: Prn-Ice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone with the KDE/vscodeFHS issue. I think you can fix it with some of the suggestions here. Remember to restart your PC after updating the portal settings.

What worked for me was
- Add this to your system nix configs
  ```nix
  xdg.portal = {
      enable = true;
      xdgOpenUsePortal = true;
    };
  ```

- Install `xdg-utils` with home-manager
