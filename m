From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tarball: backport nixos-search's subsets for JSON generation
Date: Sat, 05 Dec 2020 06:00:10 +0000
Message-ID: <105857.c739132160@nixpkgs.nixlore.dev>
In-Reply-To: <105857@nixpkgs.nixlore.dev>
References: <105857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105857#issuecomment-739132160
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How was the list generated

I don't think it was generated. It looks like it was picked out manually.

If we add another larger subset of packages, we should just manually update the list. That's a rare enough of an occurance to not cause too much trouble I think.

> Does it matter if e.g. nodePackages and nodePackages_latest are both present

For Repology, it doesn't matter. They take care of duplicates etc.

I don't know whether there are other users but I'm pretty sure there aren't. I the only thing I can think of that could possibly be using it is `nix search` but I'd have to check.

If there are users who can't deal with duplicates we could either just export the latest versions or export the longer list as a separate JSON (maybe even the [nearly complete list](https://github.com/NixOS/nixpkgs/pull/102509)).

> I assume yes because some packages might be disabled under older/newer versions of their respective runtime

Yeah that's what I was thinking too. Although, the set of packages not in both sets probably isn't too large in most cases.
