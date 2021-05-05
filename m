From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate deduplication to reduce storage and transfer
Date: Wed, 05 May 2021 20:16:13 +0000
Message-ID: <89380.c832978040@nixpkgs.nixlore.dev>
In-Reply-To: <89380@nixpkgs.nixlore.dev>
References: <89380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89380#issuecomment-832978040
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

perhaps it would be beneficial to introduce a number of compounding utilities

a) a structure that enables making locally relative references for globally unique items (so the actual hash of a dependency is no longer represented in a binary directly
b) a git pack alike replacements for nar
c) a thin delta packs that allow to pull the differences between 2 "git pack nars" effectively 

that way all software that pulls updates would be able to ask a server for the contents of a archive but subtracting the content of a prior known archive

and known upgrade paths could be cached based on cost
