From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages_12_1.cudatoolkit: Fix build failure over missing QT dependencies
Date: Sun, 18 Jun 2023 19:53:37 +0000
Message-ID: <238341.c1596249549@nixpkgs.nixlore.dev>
In-Reply-To: <238341@nixpkgs.nixlore.dev>
References: <238341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238341#issuecomment-1596249549
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [ ] Later we need to look into discarding the copies of qt6&c libraries vendored by nvidia. If we choose so, we can patch the cudatoolkit to link against the nix-built libraries instead, e.g.:

```
❯ nix-locate libQt6Multimedia.so.6
qt6.qtmultimedia.out                                  0 s /nix/store/2biw72z3w0wqf1b56ps041hhcmpndp6n-qtmultimedia-6.4.2/lib/libQt6Multimedia.so.6
```
