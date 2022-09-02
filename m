From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gzdoom: Fix kdialog not found
Date: Fri, 02 Sep 2022 21:42:56 +0000
Message-ID: <187713.c1235918232@nixpkgs.nixlore.dev>
In-Reply-To: <187713@nixpkgs.nixlore.dev>
References: <187713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187713#issuecomment-1235918232
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we can do better. Looking at the source code again: The KDE check was [introduced](https://github.com/ZDoom/gzdoom/commit/aae85a1b9169953d8dcc5f138a477d5c7d75addb) last month and the original NixOS#154918 issue dates January. I've [bumped](https://github.com/NixOS/nixpkgs/pull/189311) gzdoom fairly recently but judging by the release date, this fix wasn't included. We can try to apply that commit as a patch and see if that helps.

TLDR:
```nix
  patches = [
    (fetchpatch {
      url = "https://github.com/ZDoom/gzdoom/commit/aae85a1b9169953d8dcc5f138a477d5c7d75addb.patch";
      sha256 = "@SHA256@";
    })
  ];
```

@ThibaultLemaire could you please test this out?
