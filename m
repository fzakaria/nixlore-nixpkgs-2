From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-hooks/multiple-outputs.sh: fallback to REMOVE if out isn't in outputs
Date: Sun, 17 Jan 2021 09:56:06 +0000
Message-ID: <109599.c761763822@nixpkgs.nixlore.dev>
In-Reply-To: <109599@nixpkgs.nixlore.dev>
References: <109599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109599#issuecomment-761763822
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what you mean by "split packages".  I guess some practical examples would help.

I think it's been very rare in nixpkgs not to have $out.  One reason is that it's where typical $PREFIX goes (many tools have some notion like that).

I'm not sure about your use cases, but why REMOVE as the added fallback?  Off the top of my head, I'd expect the first output to be a better choice, which could be done (I think) simply by `$outputs` instead of `REMOVE`.  Or on the whole... perhaps it would be best to start by choosing some of the outputs as default and assign it to `$out`?  Some hooks just need some kind of overall default output (say $PREFIX).
