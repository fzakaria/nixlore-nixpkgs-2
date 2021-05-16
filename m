From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fira-code: don't use variable font
Date: Sun, 16 May 2021 12:16:31 +0000
Message-ID: <123220.c841809411@nixpkgs.nixlore.dev>
In-Reply-To: <123220@nixpkgs.nixlore.dev>
References: <123220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123220#issuecomment-841809411
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks to me the real issue lies in luaotfload. luaotfload isn't properly matching the font family name, so it is falling back to finding the font by filename instead.

```console
❯ luaotfload-tool --find 'Fira Code' --fuzzy
luaotfload | db : Reload initiated (formats: otf,ttf,ttc); reason: Font "Fira Code" not found.
luaotfload | resolve : sequence of 3 lookups yielded nothing appropriate.
luaotfload | resolve : Cannot find "Fira Code" in index.
luaotfload | resolve : Looking for close matches, this may take a while ...
luaotfload | query : Distance from "firacode": 5
    Fira Code Light
    file-icons
```

luaotfload is mistakenly thinking that "Fira Code Light" is the family name, so the following works:

```tex
\usepackage{fontspec}
\setmainfont{Fira Code Light}
```
