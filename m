From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 300x regression in binutils `strip` performance
Date: Wed, 07 Jul 2021 00:12:21 +0000
Message-ID: <129467.c875166466@nixpkgs.nixlore.dev>
In-Reply-To: <129467@nixpkgs.nixlore.dev>
References: <129467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129467#issuecomment-875166466
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin Issue is still present in `2.36.1`. But there's a fix on `master` from 1 month ago:
```
commit 956ea65cd707707c0f725930214cbc781367a831
Author: Michael Matz <matz@suse.de>
Date:   Mon Jun 7 15:52:31 2021 +0200

    bfd/elf: Don't read non-existing secondary relocs
    
    Without this we unconditionally try to slurp in secondary
    relocs for each input section, leading to quadratic behaviour
    even for strip(1).  On write-out we already used a flag to avoid
    this.
    
    So track existence of secondary relocs on read-in as well and
    only slurp in when needed.  This still doesn't implement a proper
    list of secondary reloc sections, and still would exhibit quadratic
    behaviour if most input sections have a secondary reloc section.
    But at least on normal input this avoids any slowdown from trying
    to handle secondary relocation sections.
```
I have verified that this commit fixes the issue for my example `.a` file in the issue description.

We can close this ticket when either we've backported that fix, or nixpkgs has a new binutils release that includes it.
