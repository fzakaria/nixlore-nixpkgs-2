From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: digikam is broken on release-20.09
Date: Thu, 01 Oct 2020 17:29:42 +0000
Message-ID: <98879.c702285958@nixpkgs.nixlore.dev>
In-Reply-To: <98879@nixpkgs.nixlore.dev>
References: <98879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98879#issuecomment-702285958
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to backport  #98721 to 20.09. However, the build fails with:
```
/nix/store/333six1faw9bhccsx9qw5718k6b1wiq2-stdenv-linux/setup: line 834: /nix/store/9x8vjfxjz2wv7xb90vwv5i697z6gr7d2-xz-5.2.5-bin/bin/xz: Argument list too long
```

This appears to be because some environment variables created by the cmake/KDE setup hooks are too big. For instance, on master, `CMAKE_PREFIX_PATH` is 95229 bytes, but on 20.03, it's 132149 bytes. This is probably because the latter depends on two version of Qt (e.g. qtbase-5.14.2 and qtbase-5.12.7). That might be related to #98657. @ttuegel Any ideas?
