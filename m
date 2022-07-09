From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: irssi 1.4.1 fails to build on darwin arm64
Date: Sat, 09 Jul 2022 00:41:26 +0000
Message-ID: <180308.c1179445351@nixpkgs.nixlore.dev>
In-Reply-To: <180308@nixpkgs.nixlore.dev>
References: <180308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180308#issuecomment-1179445351
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I propose another fix for this:

```nix
NIX_CFLAGS_COMPILE = ["-fno-common"];
```

Or, we can patch the code:

```cpp
THEME_REC *current_theme = NULL;
GHashTable *default_formats = NULL;
```
