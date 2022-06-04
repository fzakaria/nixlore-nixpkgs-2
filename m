From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runitor: 0.9.2 -> 0.10.0
Date: Sat, 04 Jun 2022 21:17:10 +0000
Message-ID: <175973.c1146686790@nixpkgs.nixlore.dev>
In-Reply-To: <175973@nixpkgs.nixlore.dev>
References: <175973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175973#issuecomment-1146686790
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Really `- Remove -w from the ldflags as it's implied by -s`? I did not know that.
> 
> @zowoq Do you think this quantifies for a treewide change?

Well, I was wrong about this.
`-s` implies `-w` everywhere _but_ Darwin.
Here's the relevant line: https://cs.opensource.google/go/go/+/master:src/cmd/link/internal/ld/dwarf.go;l=1632-1633
