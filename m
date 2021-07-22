From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] interception-tools: 0.6.6 -> 0.6.7
Date: Thu, 22 Jul 2021 01:23:56 +0000
Message-ID: <130893.r712304576@nixpkgs.nixlore.dev>
In-Reply-To: <130893@nixpkgs.nixlore.dev>
References: <130893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130893#pullrequestreview-712304576
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

https://gitlab.com/interception/linux/tools/-/commit/23b50b1e3eb5c00b7617044ec447ae42a24988b2

```
  prePatch = ''
    substituteInPlace CMakeLists.txt --replace \
      '"/usr/include/libevdev-1.0"' \
      "\"$(pkg-config --cflags libevdev | cut -c 3-)\""
  '';
```
is not needed anymore
```
-- Checking for module 'libevdev'
--   Found libevdev, version 1.11.0
```
