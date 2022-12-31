From: "kravemir" <kravemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: epsonscan2 - scanning utility for Epson scanners
Date: Sat, 31 Dec 2022 12:29:42 +0000
Message-ID: <207853.c1368209795@nixpkgs.nixlore.dev>
In-Reply-To: <207853@nixpkgs.nixlore.dev>
References: <207853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207853#issuecomment-1368209795
X-GitHub-Login: kravemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I spent some time on this, but probably packaging epsonscan2 isn't worth the effort. My findings:

- build is quite tricky, as the sources contain some amount of tweaks (overrides) to standard cmake variables for build/install paths, and some install commands don't use `CMAKE_INSTALL_PREFIX`,
- non-free software plugin is required for network scanning:
  - sources of epsonscan2 are hard-coded to search the plugin in same path as is the installation path of epsonscan2, which doesn't play nice the immutability,
- the scanner might be supported already by http://www.sane-project.org/sane-mfgs.html#Z-EPSON.

----

My all-in-one printer is EcoTank L3160, which isn't listed in http://www.sane-project.org/sane-mfgs.html, but is similar to EcoTank L3150. And, all that was need is the following config:

```nix
hardware.sane.enable = true;
```

Terminal output:

```
❯ scanimage -L
device `escl:https://192.168.88.152:443' is a Epson L3160 Series platen scanner

❯ scanimage --device 'escl:https://192.168.88.152:443' --format=png --output-file test.png --progress
scanimage: rounded value of br-x from 215.9 to 215.9
scanimage: rounded value of br-y from 297.18 to 297.18
Progress: 100.0%
```
