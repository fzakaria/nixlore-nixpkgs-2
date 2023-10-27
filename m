From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Fri, 27 Oct 2023 06:39:14 +0000
Message-ID: <231951.c1782379118@nixpkgs.nixlore.dev>
In-Reply-To: <231951@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#issuecomment-1782379118
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I assume this PR is not targeted for 23.11 since it is still a draft, has a merge conflict, doesn't pass CI, and the feature freeze is four days away.

Well, as you can see on the schedule: https://github.com/NixOS/nixpkgs/issues/258640 — I don't think this PR has any breaking change potential, does it, in your opinion? Therefore, I would not consider it problematic for 23.11.

The problem is that I am also a release manager of 23.11, admittedly, I would prefer spending time helping on ZHF given how frustrating this PR was for me.

Nevertheless, it really does not matter, this PR can be backported to 23.11, it has… no breaking change AFAIK?
And frankly I also do not really care if it doesn't get backported to 23.11.

> Most of the commits in this PR should probably be broken out into separate PRs. Could you please do that? Most of them seem easily approvable assuming they pass CI (however there is a CI failure specifically related to the new triples which must be fixed). Then this PR would be much more focused and easier to discuss without going off on side tangents.

- #263711 for stdenv related EFI changes.
- #263712 for the tool without any assumption of the stub.
- #263713 for the NixOS module assuming stub and tool available.
- https://github.com/NixOS/nixpkgs/pull/263714 for aarch64 bits.

This PR is kept focus on the bits which kept us occupied from the right start: the UEFI stub.

> Once you get CI passing, please check that it still passes CI if rebased on #235230.
> 
> Also:
> 
> * [lists.gnu.org/archive/html/config-patches/2023-10/msg00005.html](https://lists.gnu.org/archive/html/config-patches/2023-10/msg00005.html)

I will answer you with another patch I had laying around, I also want to fix LLVM upstream with a more proper quadruple.
