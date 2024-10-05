From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: INI format doesn't support nested sections
Date: Sat, 05 Oct 2024 17:43:38 +0000
Message-ID: <197598.c2395129459@nixpkgs.nixlore.dev>
In-Reply-To: <197598@nixpkgs.nixlore.dev>
References: <197598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197598#issuecomment-2395129459
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ended up doing this:

```nix
pkgs.formats.ini {mkKeyValue = k: v: if lib.isAttrs v then "[[${k}]]" + lib.generators.toINIWithGlobalSection {} {globalSection = v;} else lib.generators.mkKeyValueDefault {} "=" k v;}
```
