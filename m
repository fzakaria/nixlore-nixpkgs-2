From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] telegram-desktop: 4.8.4 -> 4.11.1
Date: Sun, 29 Oct 2023 14:21:36 +0000
Message-ID: <244598.c1784127810@nixpkgs.nixlore.dev>
In-Reply-To: <244598@nixpkgs.nixlore.dev>
References: <244598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244598#issuecomment-1784127810
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well it did not work, mixing multiple versions of glib is a bad idea.

The most significant difference from this and [the first one I got working](https://github.com/chaotic-cx/nyx/blob/e9e4e603686917822a53d39b6bff34d2131bb500/pkgs/telegram-desktop-git/default.nix) was that I was also pinning glib in `tg-owt`, and I had this (in telegram):

```
postFixup = ''
  qtWrapperArgs+=(
    --prefix LD_LIBRARY_PATH : "${glib_git.out}/lib"
  )
''
```
