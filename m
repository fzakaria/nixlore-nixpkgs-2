From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GraalVM builds broken for x86_64-darwin on unstable
Date: Fri, 25 Mar 2022 21:31:53 +0000
Message-ID: <165670.c1079450387@nixpkgs.nixlore.dev>
In-Reply-To: <165670@nixpkgs.nixlore.dev>
References: <165670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165670#issuecomment-1079450387
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > However, strange that this seems to be affecting only M1 and not Intel Macs. I will take a look but can't promise anything since I only have access to a Intel one.
> 
> Wait, is that true?
> 
> The machine that we reproduced this on happened to be a M1 mac running Nix in x86_64 emulation, but nothing I've seen so far indicated that Intel macs wouldn't be affected.

I am completely sure that I read in the report that it was happening only on `aarch64-darwin`, but it seems I misread. It makes more sense to happens on both anyway, since as I said `autoPatchElf` shouldn't be used on darwin at all (macOS doesn't use ELF format for binaries).

Anyway, it doesn't seem to matter to much since there is a fix already.
