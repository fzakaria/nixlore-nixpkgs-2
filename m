From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib.generators.toINI cannot generate files without "sections"
Date: Thu, 24 Dec 2020 09:28:45 +0000
Message-ID: <107491.c750822272@nixpkgs.nixlore.dev>
In-Reply-To: <107491@nixpkgs.nixlore.dev>
References: <107491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107491#issuecomment-750822272
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could add a namespace for the "global" config, such that say

```nix
toINI { globalNamespace = "top"; } { top.global = "value"; global.foo = 10; }
```
would produce
```ini
global=value

[global]
foo=10
```
and `toINI {}` (or `toINI { globalNamespace = null; }`) will give you the old behavior..
