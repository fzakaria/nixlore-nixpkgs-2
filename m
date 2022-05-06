From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] makeBinaryWrapper: add -Wno-overlength-strings
Date: Fri, 06 May 2022 14:32:05 +0000
Message-ID: <171819.c1119688583@nixpkgs.nixlore.dev>
In-Reply-To: <171819@nixpkgs.nixlore.dev>
References: <171819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171819#issuecomment-1119688583
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that was the whole point of https://github.com/NixOS/nixpkgs/pull/164163/commits/f8cc8ff5755528d9a73671481ba3d6fb00f4e8d5. But apparently Bash does not work as expected:

```bash
export FOO=bar
f() { local FOO; unset FOO; declare -p FOO; env | grep FOO; }
f
```

yields

```
declare -- FOO
FOO=bar
```

I'm not sure what's happening since that commit definitely fixed the issue for libreoffice. EDIT: I'm actually not even sure of that anymore...
