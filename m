From: "vincentbernat" <vincentbernat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] lldpd: add patch for CVE-2020-27827
Date: Fri, 18 Jun 2021 21:52:03 +0000
Message-ID: <127053.c864291602@nixpkgs.nixlore.dev>
In-Reply-To: <127053@nixpkgs.nixlore.dev>
References: <127053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127053#issuecomment-864291602
X-GitHub-Login: vincentbernat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The two patches only modify `src/daemon/protocols` which were seldomly modified between 1.0.5 and 1.0.9:

```
7d60bf30effc protocols: fix more memory leak when decoding multiple TLVs
3fd81d8953ad Fix relative include paths to be more correct and portable.
a8d3c90feca5 lldp: avoid memory leak from bad packets
1e85286ae2f2 ports: allow sending LLDP frames on a specified VLAN
```

The second one is just mangling headers and the last one does not free/allocate anything: https://github.com/lldpd/lldpd/commit/1e85286ae2f2#diff-47a8d31782d9395da05afcb0fa27de674fe5a1c83c77142c438fa935999c37da.
