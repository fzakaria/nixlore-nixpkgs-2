From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arc-theme: 20210127 -> 20210412
Date: Sat, 08 May 2021 08:10:27 +0000
Message-ID: <122103.r654971424@nixpkgs.nixlore.dev>
In-Reply-To: <122103@nixpkgs.nixlore.dev>
References: <122103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122103#pullrequestreview-654971424
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> Currently broken as install fails due to mysteriously missing AUTHORS file

```nix
postInstall = ''
  install -Dm644 -t $out/share/doc/${pname} $src/AUTHORS $src/*.md
'';
```
This should fix the build.

`AUTHORS` and the various Markdown files aren't in the Meson build directory, so we copy them from `src`.

Also, ZHF #122042
