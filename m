From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/mkDerivation: derive pname and version when not given
Date: Tue, 06 Jun 2023 11:52:19 +0000
Message-ID: <124520.c1578603094@nixpkgs.nixlore.dev>
In-Reply-To: <124520@nixpkgs.nixlore.dev>
References: <124520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124520#issuecomment-1578603094
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another reason this can be problematic is that with the current convention for unstable versions, it can split it improperly – not that there are many such packages (16 according to `comm -12 <(rg -l '\bname.+\$\{version' | sort) <(rg -l 'version = .+unstable' | sort)`).

But I would rather just treat `name` as [opaque](https://github.com/NixOS/rfcs/pull/107#issuecomment-980365015) and require explicit `pname` and `version` for project packages.
