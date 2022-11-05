From: "afreakk" <afreakk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sumneko-lua-language-server: set log path to `$XDG_CACHE_HOME`
Date: Sat, 05 Nov 2022 16:47:01 +0000
Message-ID: <197410.c1304584890@nixpkgs.nixlore.dev>
In-Reply-To: <197410@nixpkgs.nixlore.dev>
References: <197410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197410#issuecomment-1304584890
X-GitHub-Login: afreakk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,
I think this doesnt work properly for people with undefined `$XDG_CACHE_HOME` like me.
I just edited some lua files and noticed it had created some directories in random places:
```
at 17:42:20 ❯ find . -type d -name '$XDG_CACHE_HOME'
./nixos-config/$XDG_CACHE_HOME
./$XDG_CACHE_HOME
```
Should probably do something like `"${XDG_CACHE_HOME:-~/.cache}"`
