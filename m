From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/security/wrappers: simplifications and a fix for #98863
Date: Wed, 16 Nov 2022 18:51:22 +0000
Message-ID: <199599.c1317512277@nixpkgs.nixlore.dev>
In-Reply-To: <199599@nixpkgs.nixlore.dev>
References: <199599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199599#issuecomment-1317512277
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, do you not want to consider using extended attributes? That looks like the less hacky solution to me.

It is actually not that hacky. To get the elf size, all you need is this formular:

```
  elf_header.e_shoff + (elf_header.e_shnum * elf_header.e_shentsize)
```

After that its just reading from this offset till the end of the file.
