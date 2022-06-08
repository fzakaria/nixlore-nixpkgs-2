From: "LEv145" <LEv145@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problem with rtkit daemon
Date: Wed, 08 Jun 2022 11:38:15 +0000
Message-ID: <176800.c1149804230@nixpkgs.nixlore.dev>
In-Reply-To: <176800@nixpkgs.nixlore.dev>
References: <176800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176800#issuecomment-1149804230
X-GitHub-Login: LEv145
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I booted from the last configuration, it seems the daemon is working (rebooted 3 times to check for sure), perhaps when updating one of the packages in the system it stopped working

  nvd```sh
  lev@nixos  ~  nvd diff /nix/var/nix/profiles/system-{52,59}-link
  <<< /nix/var/nix/profiles/system-52-link
  >>> /nix/var/nix/profiles/system-59-link
  Version changes:
  [C.]  #01  bash                                         5.1-p16 x2 -> 5.1-p16 x2, 5.1-p8
  [C*]  #02  bzip2                                        1.0.6.0.2 x2, 1.0.6.0.2-bin x2, 1.0.6.0.2-man x2 -> 1.0.6.0.2 x3, 1.0.6.0.2-bin x2, 1.0.6.0.2-man x2
  [C+]  #03  docker-compose                               2.5.1 -> 1.29.2, 2.5.1
  [C.]  #04  expat                                        2.4.8 x2 -> 2.4.7, 2.4.8 x2
  [C.]  #05  gdbm                                         1.23 x2 -> 1.20, 1.23 x2
  [C*]  #06  glibc                                        2.34-210 x2, 2.34-210-bin x2, 2.34-210-dev x2 -> 2.33-123, 2.34-210 x2, 2.34-210-bin x2, 2.34-210-dev x2
  [C.]  #07  libffi                                       3.4.2 x2, 3.4.2-dev -> 3.4.2 x3, 3.4.2-dev
  [C.]  #08  libidn2                                      2.3.2 x2, 2.3.2-bin x2 -> 2.3.2 x3, 2.3.2-bin x2
  [C.]  #09  libunistring                                 1.0 x2 -> 0.9.10, 1.0 x2
  [C*]  #10  ncurses                                      6.3 x2, 6.3-man -> 6.2, 6.3 x2, 6.3-man
  [C.]  #11  openssl                                      1.1.1o x3, 1.1.1o-bin x2, 1.1.1o-man x2 -> 1.1.1o x4, 1.1.1o-bin x2, 1.1.1o-man x2
  [D*]  #12  pipenv                                       2022.4.8 -> 2022.1.8
  [C*]  #13  python3                                      3.10.4, 3.9.12 x3, 3.9.12-env x2 -> 3.10.4, 3.9.12 x3, 3.9.12-env, 3.9.13, 3.9.13-env
  [D.]  #14  python3.9-backports-entry-points-selectable  1.1.1 -> 1.1.0
  [C.]  #15  python3.9-certifi                            2021.10.08, 2021.10.8 -> 2021.10.08 x2, 2021.10.8
  [C.]  #16  python3.9-cryptography                       36.0.2 -> 36.0.2 x2, 36.0.2-dev
  [C.]  #17  python3.9-distlib                            0.3.4 x2 -> 0.3.3, 0.3.4
  [C.]  #18  python3.9-filelock                           3.2.1, 3.6.0 -> 3.2.1, 3.3.0
  [D.]  #19  python3.9-pip                                22.0.4 -> 21.1.3
  [C.]  #20  python3.9-platformdirs                       2.0.2, 2.5.2 -> 2.0.2, 2.4.0
  [C.]  #21  python3.9-setuptools                         61.2.0 -> 57.2.0, 61.2.0
  [C.]  #22  python3.9-six                                1.16.0 x2 -> 1.16.0 x3
  [C.]  #23  python3.9-virtualenv                         20.14.0 x2 -> 20.14.0, 20.8.1
  [D.]  #24  python3.9-virtualenv-clone                   0.5.7 -> 0.5.6
  [C.]  #25  readline                                     6.3p08 x2, 8.1p2 x2 -> 6.3p08 x3, 8.1p2 x2
  [C.]  #26  sqlite                                       3.38.5 x2, 3.38.5-bin -> 3.36.0, 3.38.5 x2, 3.38.5-bin
  [C.]  #27  tzdata                                       2022a x2 -> 2022a x3
  [C*]  #28  xz                                           5.2.5 x2, 5.2.5-bin x2, 5.2.5-doc, 5.2.5-man -> 5.2.5 x3, 5.2.5-bin x2, 5.2.5-doc, 5.2.5-man
  [C.]  #29  zlib                                         1.2.12 x2, 1.2.12-dev -> 1.2.12 x3, 1.2.12-dev
  Added packages:
  [A.]  #01  daemon.json                     <none>
  [A.]  #02  mime-types                      9
  [A.]  #03  python3.9-async-generator       1.10
  [A.]  #04  python3.9-async-timeout         4.0.2
  [A.]  #05  python3.9-bcrypt                3.2.0
  [A.]  #06  python3.9-cached-property       1.5.2
  [A.]  #07  python3.9-click                 8.1.3
  [A.]  #08  python3.9-colorama              0.4.4
  [A.]  #09  python3.9-curio                 1.5
  [A.]  #10  python3.9-distro                1.7.0
  [A.]  #11  python3.9-docker                5.0.3
  [A.]  #12  python3.9-dockerpty             0.4.1
  [A.]  #13  python3.9-jsonschema            4.5.1
  [A.]  #14  python3.9-outcome               1.1.0
  [A.]  #15  python3.9-paramiko              2.10.4
  [A.]  #16  python3.9-pyasn1                0.4.8
  [A.]  #17  python3.9-pynacl                1.5.0
  [A.]  #18  python3.9-pyrsistent            0.18.1
  [A.]  #19  python3.9-python-dotenv         0.20.0
  [A.]  #20  python3.9-python-socks          2.0.3
  [A.]  #21  python3.9-pyyaml                6.0
  [A.]  #22  python3.9-sniffio               1.2.0
  [A.]  #23  python3.9-sortedcontainers      2.4.0
  [A.]  #24  python3.9-texttable             1.6.4
  [A.]  #25  python3.9-trio                  0.20.0
  [A.]  #26  python3.9-typing-extensions     4.1.1
  [A.]  #27  python3.9-websocket-client      1.3.2
  [A.]  #28  unit-docker-prune.service       <none>
  [A.]  #29  unit-docker.service             <none>
  [A.]  #30  unit-docker.socket              <none>
  [A.]  #31  unit-script-docker-prune-start  <none>
  Closure size: 2030 -> 2083 (80 paths added, 27 paths removed, delta +53).
  ```
  environment.systemPackages```cs
  environment.systemPackages = with pkgs; [
    vim
    wget
    curl
    git
    htop
    neofetch
    rar
    unrar
    flameshot
    firefox
    chromium
    docker-compose
    vscode
    jetbrains.pycharm-community
    python39Full python310 nixos2111.pipenv poetry
    discord discord-canary betterdiscordctl
    tdesktop
    libsForQt5.kdenlive
    obs-studio
    kdeconnect
    gparted
    libsForQt5.ark
    libreoffice
    vlc
  ];
  ```
